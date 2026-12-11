.class Lcom/cerience/reader/pdf/CCITTFaxStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "CCITTFaxStream.java"


# static fields
.field public static final blackTab1:[[S

.field public static final blackTab2:[[S

.field public static final blackTab3:[[S

.field public static final ccittEOL:S = -0x2s

.field public static final twoDimHoriz:I = 0x1

.field public static final twoDimPass:I = 0x0

.field public static final twoDimTab1:[[S

.field public static final twoDimVert0:I = 0x2

.field public static final twoDimVertL1:I = 0x4

.field public static final twoDimVertL2:I = 0x6

.field public static final twoDimVertL3:I = 0x8

.field public static final twoDimVertR1:I = 0x3

.field public static final twoDimVertR2:I = 0x5

.field public static final twoDimVertR3:I = 0x7

.field public static final whiteTab1:[[S

.field public static final whiteTab2:[[S


# instance fields
.field private a0:I

.field private b1:I

.field private black:Z

.field private buf:I

.field private byteAlign:Z

.field private codingLine:[S

.field private columns:I

.field private encoding:I

.field private endOfBlock:Z

.field private endOfLine:Z

.field private eof:Z

.field private inputBits:I

.field private inputBuf:I

.field private nextLine2D:Z

.field private outputBits:I

.field private refLine:[S

.field private row:I

.field private rows:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/16 v7, 0x8

    const/16 v6, 0xa

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v3, 0x2

    .line 48
    const/16 v0, 0x80

    new-array v0, v0, [[S

    .line 49
    new-array v1, v3, [S

    fill-array-data v1, :array_0

    aput-object v1, v0, v4

    const/4 v1, 0x1

    new-array v2, v3, [S

    fill-array-data v2, :array_1

    aput-object v2, v0, v1

    .line 50
    new-array v1, v3, [S

    fill-array-data v1, :array_2

    aput-object v1, v0, v3

    const/4 v1, 0x3

    .line 51
    new-array v2, v3, [S

    fill-array-data v2, :array_3

    aput-object v2, v0, v1

    .line 52
    new-array v1, v3, [S

    fill-array-data v1, :array_4

    aput-object v1, v0, v5

    const/4 v1, 0x5

    new-array v2, v3, [S

    fill-array-data v2, :array_5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 53
    new-array v2, v3, [S

    fill-array-data v2, :array_6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [S

    fill-array-data v2, :array_7

    aput-object v2, v0, v1

    .line 54
    new-array v1, v3, [S

    aput-short v5, v1, v4

    aput-object v1, v0, v7

    const/16 v1, 0x9

    new-array v2, v3, [S

    aput-short v5, v2, v4

    aput-object v2, v0, v1

    .line 55
    new-array v1, v3, [S

    aput-short v5, v1, v4

    aput-object v1, v0, v6

    const/16 v1, 0xb

    new-array v2, v3, [S

    aput-short v5, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 56
    new-array v2, v3, [S

    aput-short v5, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [S

    aput-short v5, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 57
    new-array v2, v3, [S

    aput-short v5, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [S

    aput-short v5, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 58
    new-array v2, v3, [S

    fill-array-data v2, :array_8

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [S

    fill-array-data v2, :array_9

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 59
    new-array v2, v3, [S

    fill-array-data v2, :array_a

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v3, [S

    fill-array-data v2, :array_b

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 60
    new-array v2, v3, [S

    fill-array-data v2, :array_c

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v3, [S

    fill-array-data v2, :array_d

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 61
    new-array v2, v3, [S

    fill-array-data v2, :array_e

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v3, [S

    fill-array-data v2, :array_f

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 62
    new-array v2, v3, [S

    fill-array-data v2, :array_10

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v3, [S

    fill-array-data v2, :array_11

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 63
    new-array v2, v3, [S

    fill-array-data v2, :array_12

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v3, [S

    fill-array-data v2, :array_13

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 64
    new-array v2, v3, [S

    fill-array-data v2, :array_14

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v3, [S

    fill-array-data v2, :array_15

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 65
    new-array v2, v3, [S

    fill-array-data v2, :array_16

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v3, [S

    fill-array-data v2, :array_17

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 66
    new-array v2, v3, [S

    fill-array-data v2, :array_18

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v3, [S

    fill-array-data v2, :array_19

    aput-object v2, v0, v1

    const/16 v1, 0x22

    .line 67
    new-array v2, v3, [S

    fill-array-data v2, :array_1a

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v3, [S

    fill-array-data v2, :array_1b

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 68
    new-array v2, v3, [S

    fill-array-data v2, :array_1c

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v3, [S

    fill-array-data v2, :array_1d

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 69
    new-array v2, v3, [S

    fill-array-data v2, :array_1e

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v3, [S

    fill-array-data v2, :array_1f

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 70
    new-array v2, v3, [S

    fill-array-data v2, :array_20

    aput-object v2, v0, v1

    const/16 v1, 0x29

    new-array v2, v3, [S

    fill-array-data v2, :array_21

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 71
    new-array v2, v3, [S

    fill-array-data v2, :array_22

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    new-array v2, v3, [S

    fill-array-data v2, :array_23

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 72
    new-array v2, v3, [S

    fill-array-data v2, :array_24

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    new-array v2, v3, [S

    fill-array-data v2, :array_25

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 73
    new-array v2, v3, [S

    fill-array-data v2, :array_26

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v3, [S

    fill-array-data v2, :array_27

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 74
    new-array v2, v3, [S

    fill-array-data v2, :array_28

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v3, [S

    fill-array-data v2, :array_29

    aput-object v2, v0, v1

    const/16 v1, 0x32

    .line 75
    new-array v2, v3, [S

    fill-array-data v2, :array_2a

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v3, [S

    fill-array-data v2, :array_2b

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 76
    new-array v2, v3, [S

    fill-array-data v2, :array_2c

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v3, [S

    fill-array-data v2, :array_2d

    aput-object v2, v0, v1

    const/16 v1, 0x36

    .line 77
    new-array v2, v3, [S

    fill-array-data v2, :array_2e

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v3, [S

    fill-array-data v2, :array_2f

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 78
    new-array v2, v3, [S

    fill-array-data v2, :array_30

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v3, [S

    fill-array-data v2, :array_31

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    .line 79
    new-array v2, v3, [S

    fill-array-data v2, :array_32

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v3, [S

    fill-array-data v2, :array_33

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 80
    new-array v2, v3, [S

    fill-array-data v2, :array_34

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v3, [S

    fill-array-data v2, :array_35

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    .line 81
    new-array v2, v3, [S

    fill-array-data v2, :array_36

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    new-array v2, v3, [S

    fill-array-data v2, :array_37

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 82
    new-array v2, v3, [S

    fill-array-data v2, :array_38

    aput-object v2, v0, v1

    const/16 v1, 0x41

    new-array v2, v3, [S

    fill-array-data v2, :array_39

    aput-object v2, v0, v1

    const/16 v1, 0x42

    .line 83
    new-array v2, v3, [S

    fill-array-data v2, :array_3a

    aput-object v2, v0, v1

    const/16 v1, 0x43

    new-array v2, v3, [S

    fill-array-data v2, :array_3b

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 84
    new-array v2, v3, [S

    fill-array-data v2, :array_3c

    aput-object v2, v0, v1

    const/16 v1, 0x45

    new-array v2, v3, [S

    fill-array-data v2, :array_3d

    aput-object v2, v0, v1

    const/16 v1, 0x46

    .line 85
    new-array v2, v3, [S

    fill-array-data v2, :array_3e

    aput-object v2, v0, v1

    const/16 v1, 0x47

    new-array v2, v3, [S

    fill-array-data v2, :array_3f

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 86
    new-array v2, v3, [S

    fill-array-data v2, :array_40

    aput-object v2, v0, v1

    const/16 v1, 0x49

    new-array v2, v3, [S

    fill-array-data v2, :array_41

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 87
    new-array v2, v3, [S

    fill-array-data v2, :array_42

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    new-array v2, v3, [S

    fill-array-data v2, :array_43

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 88
    new-array v2, v3, [S

    fill-array-data v2, :array_44

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    new-array v2, v3, [S

    fill-array-data v2, :array_45

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    .line 89
    new-array v2, v3, [S

    fill-array-data v2, :array_46

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    new-array v2, v3, [S

    fill-array-data v2, :array_47

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 90
    new-array v2, v3, [S

    fill-array-data v2, :array_48

    aput-object v2, v0, v1

    const/16 v1, 0x51

    new-array v2, v3, [S

    fill-array-data v2, :array_49

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 91
    new-array v2, v3, [S

    fill-array-data v2, :array_4a

    aput-object v2, v0, v1

    const/16 v1, 0x53

    new-array v2, v3, [S

    fill-array-data v2, :array_4b

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 92
    new-array v2, v3, [S

    fill-array-data v2, :array_4c

    aput-object v2, v0, v1

    const/16 v1, 0x55

    new-array v2, v3, [S

    fill-array-data v2, :array_4d

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 93
    new-array v2, v3, [S

    fill-array-data v2, :array_4e

    aput-object v2, v0, v1

    const/16 v1, 0x57

    new-array v2, v3, [S

    fill-array-data v2, :array_4f

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 94
    new-array v2, v3, [S

    fill-array-data v2, :array_50

    aput-object v2, v0, v1

    const/16 v1, 0x59

    new-array v2, v3, [S

    fill-array-data v2, :array_51

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 95
    new-array v2, v3, [S

    fill-array-data v2, :array_52

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    new-array v2, v3, [S

    fill-array-data v2, :array_53

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 96
    new-array v2, v3, [S

    fill-array-data v2, :array_54

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    new-array v2, v3, [S

    fill-array-data v2, :array_55

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    .line 97
    new-array v2, v3, [S

    fill-array-data v2, :array_56

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    new-array v2, v3, [S

    fill-array-data v2, :array_57

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 98
    new-array v2, v3, [S

    fill-array-data v2, :array_58

    aput-object v2, v0, v1

    const/16 v1, 0x61

    new-array v2, v3, [S

    fill-array-data v2, :array_59

    aput-object v2, v0, v1

    const/16 v1, 0x62

    .line 99
    new-array v2, v3, [S

    fill-array-data v2, :array_5a

    aput-object v2, v0, v1

    const/16 v1, 0x63

    new-array v2, v3, [S

    fill-array-data v2, :array_5b

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 100
    new-array v2, v3, [S

    fill-array-data v2, :array_5c

    aput-object v2, v0, v1

    const/16 v1, 0x65

    new-array v2, v3, [S

    fill-array-data v2, :array_5d

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 101
    new-array v2, v3, [S

    fill-array-data v2, :array_5e

    aput-object v2, v0, v1

    const/16 v1, 0x67

    new-array v2, v3, [S

    fill-array-data v2, :array_5f

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 102
    new-array v2, v3, [S

    fill-array-data v2, :array_60

    aput-object v2, v0, v1

    const/16 v1, 0x69

    new-array v2, v3, [S

    fill-array-data v2, :array_61

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 103
    new-array v2, v3, [S

    fill-array-data v2, :array_62

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    new-array v2, v3, [S

    fill-array-data v2, :array_63

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 104
    new-array v2, v3, [S

    fill-array-data v2, :array_64

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    new-array v2, v3, [S

    fill-array-data v2, :array_65

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 105
    new-array v2, v3, [S

    fill-array-data v2, :array_66

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    new-array v2, v3, [S

    fill-array-data v2, :array_67

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 106
    new-array v2, v3, [S

    fill-array-data v2, :array_68

    aput-object v2, v0, v1

    const/16 v1, 0x71

    new-array v2, v3, [S

    fill-array-data v2, :array_69

    aput-object v2, v0, v1

    const/16 v1, 0x72

    .line 107
    new-array v2, v3, [S

    fill-array-data v2, :array_6a

    aput-object v2, v0, v1

    const/16 v1, 0x73

    new-array v2, v3, [S

    fill-array-data v2, :array_6b

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 108
    new-array v2, v3, [S

    fill-array-data v2, :array_6c

    aput-object v2, v0, v1

    const/16 v1, 0x75

    new-array v2, v3, [S

    fill-array-data v2, :array_6d

    aput-object v2, v0, v1

    const/16 v1, 0x76

    .line 109
    new-array v2, v3, [S

    fill-array-data v2, :array_6e

    aput-object v2, v0, v1

    const/16 v1, 0x77

    new-array v2, v3, [S

    fill-array-data v2, :array_6f

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 110
    new-array v2, v3, [S

    fill-array-data v2, :array_70

    aput-object v2, v0, v1

    const/16 v1, 0x79

    new-array v2, v3, [S

    fill-array-data v2, :array_71

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    .line 111
    new-array v2, v3, [S

    fill-array-data v2, :array_72

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    new-array v2, v3, [S

    fill-array-data v2, :array_73

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 112
    new-array v2, v3, [S

    fill-array-data v2, :array_74

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    new-array v2, v3, [S

    fill-array-data v2, :array_75

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    .line 113
    new-array v2, v3, [S

    fill-array-data v2, :array_76

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    new-array v2, v3, [S

    fill-array-data v2, :array_77

    aput-object v2, v0, v1

    .line 48
    sput-object v0, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    .line 120
    const/16 v0, 0x20

    new-array v0, v0, [[S

    .line 121
    new-array v1, v3, [S

    fill-array-data v1, :array_78

    aput-object v1, v0, v4

    const/4 v1, 0x1

    .line 122
    new-array v2, v3, [S

    fill-array-data v2, :array_79

    aput-object v2, v0, v1

    .line 123
    new-array v1, v3, [S

    fill-array-data v1, :array_7a

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [S

    fill-array-data v2, :array_7b

    aput-object v2, v0, v1

    .line 124
    new-array v1, v3, [S

    fill-array-data v1, :array_7c

    aput-object v1, v0, v5

    const/4 v1, 0x5

    new-array v2, v3, [S

    fill-array-data v2, :array_7d

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [S

    fill-array-data v2, :array_7e

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [S

    fill-array-data v2, :array_7f

    aput-object v2, v0, v1

    .line 125
    new-array v1, v3, [S

    fill-array-data v1, :array_80

    aput-object v1, v0, v7

    const/16 v1, 0x9

    new-array v2, v3, [S

    fill-array-data v2, :array_81

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_82

    aput-object v1, v0, v6

    const/16 v1, 0xb

    new-array v2, v3, [S

    fill-array-data v2, :array_83

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 126
    new-array v2, v3, [S

    fill-array-data v2, :array_84

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [S

    fill-array-data v2, :array_85

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v3, [S

    fill-array-data v2, :array_86

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [S

    fill-array-data v2, :array_87

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 127
    new-array v2, v3, [S

    fill-array-data v2, :array_88

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [S

    fill-array-data v2, :array_89

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 128
    new-array v2, v3, [S

    fill-array-data v2, :array_8a

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 129
    new-array v2, v3, [S

    fill-array-data v2, :array_8b

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 130
    new-array v2, v3, [S

    fill-array-data v2, :array_8c

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 131
    new-array v2, v3, [S

    fill-array-data v2, :array_8d

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 132
    new-array v2, v3, [S

    fill-array-data v2, :array_8e

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 133
    new-array v2, v3, [S

    fill-array-data v2, :array_8f

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 134
    new-array v2, v3, [S

    fill-array-data v2, :array_90

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v3, [S

    fill-array-data v2, :array_91

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 135
    new-array v2, v3, [S

    fill-array-data v2, :array_92

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v3, [S

    fill-array-data v2, :array_93

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 136
    new-array v2, v3, [S

    fill-array-data v2, :array_94

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 137
    new-array v2, v3, [S

    fill-array-data v2, :array_95

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 138
    new-array v2, v3, [S

    fill-array-data v2, :array_96

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 139
    new-array v2, v3, [S

    fill-array-data v2, :array_97

    aput-object v2, v0, v1

    .line 120
    sput-object v0, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab1:[[S

    .line 142
    const/16 v0, 0x200

    new-array v0, v0, [[S

    .line 143
    new-array v1, v3, [S

    fill-array-data v1, :array_98

    aput-object v1, v0, v4

    const/4 v1, 0x1

    new-array v2, v3, [S

    fill-array-data v2, :array_99

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_9a

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [S

    fill-array-data v2, :array_9b

    aput-object v2, v0, v1

    .line 144
    new-array v1, v3, [S

    fill-array-data v1, :array_9c

    aput-object v1, v0, v5

    const/4 v1, 0x5

    new-array v2, v3, [S

    fill-array-data v2, :array_9d

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 145
    new-array v2, v3, [S

    fill-array-data v2, :array_9e

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [S

    fill-array-data v2, :array_9f

    aput-object v2, v0, v1

    .line 146
    new-array v1, v3, [S

    fill-array-data v1, :array_a0

    aput-object v1, v0, v7

    const/16 v1, 0x9

    new-array v2, v3, [S

    fill-array-data v2, :array_a1

    aput-object v2, v0, v1

    .line 147
    new-array v1, v3, [S

    fill-array-data v1, :array_a2

    aput-object v1, v0, v6

    const/16 v1, 0xb

    new-array v2, v3, [S

    fill-array-data v2, :array_a3

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 148
    new-array v2, v3, [S

    fill-array-data v2, :array_a4

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [S

    fill-array-data v2, :array_a5

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v3, [S

    fill-array-data v2, :array_a6

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [S

    fill-array-data v2, :array_a7

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 149
    new-array v2, v3, [S

    fill-array-data v2, :array_a8

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [S

    fill-array-data v2, :array_a9

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v3, [S

    fill-array-data v2, :array_aa

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v3, [S

    fill-array-data v2, :array_ab

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 150
    new-array v2, v3, [S

    fill-array-data v2, :array_ac

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v3, [S

    fill-array-data v2, :array_ad

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 151
    new-array v2, v3, [S

    fill-array-data v2, :array_ae

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v3, [S

    fill-array-data v2, :array_af

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 152
    new-array v2, v3, [S

    fill-array-data v2, :array_b0

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v3, [S

    fill-array-data v2, :array_b1

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v3, [S

    fill-array-data v2, :array_b2

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v3, [S

    fill-array-data v2, :array_b3

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 153
    new-array v2, v3, [S

    fill-array-data v2, :array_b4

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v3, [S

    fill-array-data v2, :array_b5

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v3, [S

    fill-array-data v2, :array_b6

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v3, [S

    fill-array-data v2, :array_b7

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 154
    new-array v2, v3, [S

    fill-array-data v2, :array_b8

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v3, [S

    fill-array-data v2, :array_b9

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v3, [S

    fill-array-data v2, :array_ba

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v3, [S

    fill-array-data v2, :array_bb

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 155
    new-array v2, v3, [S

    fill-array-data v2, :array_bc

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v3, [S

    fill-array-data v2, :array_bd

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 156
    new-array v2, v3, [S

    fill-array-data v2, :array_be

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v3, [S

    fill-array-data v2, :array_bf

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 157
    new-array v2, v3, [S

    fill-array-data v2, :array_c0

    aput-object v2, v0, v1

    const/16 v1, 0x29

    new-array v2, v3, [S

    fill-array-data v2, :array_c1

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 158
    new-array v2, v3, [S

    fill-array-data v2, :array_c2

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    new-array v2, v3, [S

    fill-array-data v2, :array_c3

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 159
    new-array v2, v3, [S

    fill-array-data v2, :array_c4

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    new-array v2, v3, [S

    fill-array-data v2, :array_c5

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 160
    new-array v2, v3, [S

    fill-array-data v2, :array_c6

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v3, [S

    fill-array-data v2, :array_c7

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 161
    new-array v2, v3, [S

    fill-array-data v2, :array_c8

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v3, [S

    fill-array-data v2, :array_c9

    aput-object v2, v0, v1

    const/16 v1, 0x32

    new-array v2, v3, [S

    fill-array-data v2, :array_ca

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v3, [S

    fill-array-data v2, :array_cb

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 162
    new-array v2, v3, [S

    fill-array-data v2, :array_cc

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v3, [S

    fill-array-data v2, :array_cd

    aput-object v2, v0, v1

    const/16 v1, 0x36

    .line 163
    new-array v2, v3, [S

    fill-array-data v2, :array_ce

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v3, [S

    fill-array-data v2, :array_cf

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 164
    new-array v2, v3, [S

    fill-array-data v2, :array_d0

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v3, [S

    fill-array-data v2, :array_d1

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    new-array v2, v3, [S

    fill-array-data v2, :array_d2

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v3, [S

    fill-array-data v2, :array_d3

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 165
    new-array v2, v3, [S

    fill-array-data v2, :array_d4

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v3, [S

    fill-array-data v2, :array_d5

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    new-array v2, v3, [S

    fill-array-data v2, :array_d6

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    new-array v2, v3, [S

    fill-array-data v2, :array_d7

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 166
    new-array v2, v3, [S

    fill-array-data v2, :array_d8

    aput-object v2, v0, v1

    const/16 v1, 0x41

    new-array v2, v3, [S

    fill-array-data v2, :array_d9

    aput-object v2, v0, v1

    const/16 v1, 0x42

    new-array v2, v3, [S

    fill-array-data v2, :array_da

    aput-object v2, v0, v1

    const/16 v1, 0x43

    new-array v2, v3, [S

    fill-array-data v2, :array_db

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 167
    new-array v2, v3, [S

    fill-array-data v2, :array_dc

    aput-object v2, v0, v1

    const/16 v1, 0x45

    new-array v2, v3, [S

    fill-array-data v2, :array_dd

    aput-object v2, v0, v1

    const/16 v1, 0x46

    new-array v2, v3, [S

    fill-array-data v2, :array_de

    aput-object v2, v0, v1

    const/16 v1, 0x47

    new-array v2, v3, [S

    fill-array-data v2, :array_df

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 168
    new-array v2, v3, [S

    fill-array-data v2, :array_e0

    aput-object v2, v0, v1

    const/16 v1, 0x49

    new-array v2, v3, [S

    fill-array-data v2, :array_e1

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 169
    new-array v2, v3, [S

    fill-array-data v2, :array_e2

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    new-array v2, v3, [S

    fill-array-data v2, :array_e3

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 170
    new-array v2, v3, [S

    fill-array-data v2, :array_e4

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    new-array v2, v3, [S

    fill-array-data v2, :array_e5

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    new-array v2, v3, [S

    fill-array-data v2, :array_e6

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    new-array v2, v3, [S

    fill-array-data v2, :array_e7

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 171
    new-array v2, v3, [S

    fill-array-data v2, :array_e8

    aput-object v2, v0, v1

    const/16 v1, 0x51

    new-array v2, v3, [S

    fill-array-data v2, :array_e9

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 172
    new-array v2, v3, [S

    fill-array-data v2, :array_ea

    aput-object v2, v0, v1

    const/16 v1, 0x53

    new-array v2, v3, [S

    fill-array-data v2, :array_eb

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 173
    new-array v2, v3, [S

    fill-array-data v2, :array_ec

    aput-object v2, v0, v1

    const/16 v1, 0x55

    new-array v2, v3, [S

    fill-array-data v2, :array_ed

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 174
    new-array v2, v3, [S

    fill-array-data v2, :array_ee

    aput-object v2, v0, v1

    const/16 v1, 0x57

    new-array v2, v3, [S

    fill-array-data v2, :array_ef

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 175
    new-array v2, v3, [S

    fill-array-data v2, :array_f0

    aput-object v2, v0, v1

    const/16 v1, 0x59

    new-array v2, v3, [S

    fill-array-data v2, :array_f1

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 176
    new-array v2, v3, [S

    fill-array-data v2, :array_f2

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    new-array v2, v3, [S

    fill-array-data v2, :array_f3

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 177
    new-array v2, v3, [S

    fill-array-data v2, :array_f4

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    new-array v2, v3, [S

    fill-array-data v2, :array_f5

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    new-array v2, v3, [S

    fill-array-data v2, :array_f6

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    new-array v2, v3, [S

    fill-array-data v2, :array_f7

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 178
    new-array v2, v3, [S

    fill-array-data v2, :array_f8

    aput-object v2, v0, v1

    const/16 v1, 0x61

    new-array v2, v3, [S

    fill-array-data v2, :array_f9

    aput-object v2, v0, v1

    const/16 v1, 0x62

    new-array v2, v3, [S

    fill-array-data v2, :array_fa

    aput-object v2, v0, v1

    const/16 v1, 0x63

    new-array v2, v3, [S

    fill-array-data v2, :array_fb

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 179
    new-array v2, v3, [S

    fill-array-data v2, :array_fc

    aput-object v2, v0, v1

    const/16 v1, 0x65

    new-array v2, v3, [S

    fill-array-data v2, :array_fd

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 180
    new-array v2, v3, [S

    fill-array-data v2, :array_fe

    aput-object v2, v0, v1

    const/16 v1, 0x67

    new-array v2, v3, [S

    fill-array-data v2, :array_ff

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 181
    new-array v2, v3, [S

    fill-array-data v2, :array_100

    aput-object v2, v0, v1

    const/16 v1, 0x69

    new-array v2, v3, [S

    fill-array-data v2, :array_101

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 182
    new-array v2, v3, [S

    aput-short v7, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    new-array v2, v3, [S

    aput-short v7, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 183
    new-array v2, v3, [S

    fill-array-data v2, :array_102

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    new-array v2, v3, [S

    fill-array-data v2, :array_103

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 184
    new-array v2, v3, [S

    fill-array-data v2, :array_104

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    new-array v2, v3, [S

    fill-array-data v2, :array_105

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 185
    new-array v2, v3, [S

    fill-array-data v2, :array_106

    aput-object v2, v0, v1

    const/16 v1, 0x71

    new-array v2, v3, [S

    fill-array-data v2, :array_107

    aput-object v2, v0, v1

    const/16 v1, 0x72

    new-array v2, v3, [S

    fill-array-data v2, :array_108

    aput-object v2, v0, v1

    const/16 v1, 0x73

    new-array v2, v3, [S

    fill-array-data v2, :array_109

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 186
    new-array v2, v3, [S

    fill-array-data v2, :array_10a

    aput-object v2, v0, v1

    const/16 v1, 0x75

    new-array v2, v3, [S

    fill-array-data v2, :array_10b

    aput-object v2, v0, v1

    const/16 v1, 0x76

    new-array v2, v3, [S

    fill-array-data v2, :array_10c

    aput-object v2, v0, v1

    const/16 v1, 0x77

    new-array v2, v3, [S

    fill-array-data v2, :array_10d

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 187
    new-array v2, v3, [S

    fill-array-data v2, :array_10e

    aput-object v2, v0, v1

    const/16 v1, 0x79

    new-array v2, v3, [S

    fill-array-data v2, :array_10f

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    new-array v2, v3, [S

    fill-array-data v2, :array_110

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    new-array v2, v3, [S

    fill-array-data v2, :array_111

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 188
    new-array v2, v3, [S

    fill-array-data v2, :array_112

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    new-array v2, v3, [S

    fill-array-data v2, :array_113

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    new-array v2, v3, [S

    fill-array-data v2, :array_114

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    new-array v2, v3, [S

    fill-array-data v2, :array_115

    aput-object v2, v0, v1

    const/16 v1, 0x80

    .line 189
    new-array v2, v3, [S

    fill-array-data v2, :array_116

    aput-object v2, v0, v1

    const/16 v1, 0x81

    new-array v2, v3, [S

    fill-array-data v2, :array_117

    aput-object v2, v0, v1

    const/16 v1, 0x82

    new-array v2, v3, [S

    fill-array-data v2, :array_118

    aput-object v2, v0, v1

    const/16 v1, 0x83

    new-array v2, v3, [S

    fill-array-data v2, :array_119

    aput-object v2, v0, v1

    const/16 v1, 0x84

    .line 190
    new-array v2, v3, [S

    fill-array-data v2, :array_11a

    aput-object v2, v0, v1

    const/16 v1, 0x85

    new-array v2, v3, [S

    fill-array-data v2, :array_11b

    aput-object v2, v0, v1

    const/16 v1, 0x86

    new-array v2, v3, [S

    fill-array-data v2, :array_11c

    aput-object v2, v0, v1

    const/16 v1, 0x87

    new-array v2, v3, [S

    fill-array-data v2, :array_11d

    aput-object v2, v0, v1

    const/16 v1, 0x88

    .line 191
    new-array v2, v3, [S

    fill-array-data v2, :array_11e

    aput-object v2, v0, v1

    const/16 v1, 0x89

    new-array v2, v3, [S

    fill-array-data v2, :array_11f

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    new-array v2, v3, [S

    fill-array-data v2, :array_120

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    new-array v2, v3, [S

    fill-array-data v2, :array_121

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    .line 192
    new-array v2, v3, [S

    fill-array-data v2, :array_122

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    new-array v2, v3, [S

    fill-array-data v2, :array_123

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    new-array v2, v3, [S

    fill-array-data v2, :array_124

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    new-array v2, v3, [S

    fill-array-data v2, :array_125

    aput-object v2, v0, v1

    const/16 v1, 0x90

    .line 193
    new-array v2, v3, [S

    fill-array-data v2, :array_126

    aput-object v2, v0, v1

    const/16 v1, 0x91

    new-array v2, v3, [S

    fill-array-data v2, :array_127

    aput-object v2, v0, v1

    const/16 v1, 0x92

    new-array v2, v3, [S

    fill-array-data v2, :array_128

    aput-object v2, v0, v1

    const/16 v1, 0x93

    new-array v2, v3, [S

    fill-array-data v2, :array_129

    aput-object v2, v0, v1

    const/16 v1, 0x94

    .line 194
    new-array v2, v3, [S

    fill-array-data v2, :array_12a

    aput-object v2, v0, v1

    const/16 v1, 0x95

    new-array v2, v3, [S

    fill-array-data v2, :array_12b

    aput-object v2, v0, v1

    const/16 v1, 0x96

    .line 195
    new-array v2, v3, [S

    fill-array-data v2, :array_12c

    aput-object v2, v0, v1

    const/16 v1, 0x97

    new-array v2, v3, [S

    fill-array-data v2, :array_12d

    aput-object v2, v0, v1

    const/16 v1, 0x98

    .line 196
    new-array v2, v3, [S

    fill-array-data v2, :array_12e

    aput-object v2, v0, v1

    const/16 v1, 0x99

    .line 197
    new-array v2, v3, [S

    fill-array-data v2, :array_12f

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    .line 198
    new-array v2, v3, [S

    fill-array-data v2, :array_130

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    .line 199
    new-array v2, v3, [S

    fill-array-data v2, :array_131

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    .line 200
    new-array v2, v3, [S

    fill-array-data v2, :array_132

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    new-array v2, v3, [S

    fill-array-data v2, :array_133

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    new-array v2, v3, [S

    fill-array-data v2, :array_134

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    new-array v2, v3, [S

    fill-array-data v2, :array_135

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    .line 201
    new-array v2, v3, [S

    fill-array-data v2, :array_136

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    new-array v2, v3, [S

    fill-array-data v2, :array_137

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    new-array v2, v3, [S

    fill-array-data v2, :array_138

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    new-array v2, v3, [S

    fill-array-data v2, :array_139

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    .line 202
    new-array v2, v3, [S

    fill-array-data v2, :array_13a

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    new-array v2, v3, [S

    fill-array-data v2, :array_13b

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    .line 203
    new-array v2, v3, [S

    fill-array-data v2, :array_13c

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    new-array v2, v3, [S

    fill-array-data v2, :array_13d

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    .line 204
    new-array v2, v3, [S

    fill-array-data v2, :array_13e

    aput-object v2, v0, v1

    const/16 v1, 0xa9

    new-array v2, v3, [S

    fill-array-data v2, :array_13f

    aput-object v2, v0, v1

    const/16 v1, 0xaa

    .line 205
    new-array v2, v3, [S

    fill-array-data v2, :array_140

    aput-object v2, v0, v1

    const/16 v1, 0xab

    new-array v2, v3, [S

    fill-array-data v2, :array_141

    aput-object v2, v0, v1

    const/16 v1, 0xac

    .line 206
    new-array v2, v3, [S

    fill-array-data v2, :array_142

    aput-object v2, v0, v1

    const/16 v1, 0xad

    new-array v2, v3, [S

    fill-array-data v2, :array_143

    aput-object v2, v0, v1

    const/16 v1, 0xae

    new-array v2, v3, [S

    fill-array-data v2, :array_144

    aput-object v2, v0, v1

    const/16 v1, 0xaf

    new-array v2, v3, [S

    fill-array-data v2, :array_145

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    .line 207
    new-array v2, v3, [S

    fill-array-data v2, :array_146

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    new-array v2, v3, [S

    fill-array-data v2, :array_147

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    .line 208
    new-array v2, v3, [S

    fill-array-data v2, :array_148

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    new-array v2, v3, [S

    fill-array-data v2, :array_149

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    .line 209
    new-array v2, v3, [S

    fill-array-data v2, :array_14a

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    new-array v2, v3, [S

    fill-array-data v2, :array_14b

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    .line 210
    new-array v2, v3, [S

    fill-array-data v2, :array_14c

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    new-array v2, v3, [S

    fill-array-data v2, :array_14d

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    .line 211
    new-array v2, v3, [S

    fill-array-data v2, :array_14e

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    new-array v2, v3, [S

    fill-array-data v2, :array_14f

    aput-object v2, v0, v1

    const/16 v1, 0xba

    new-array v2, v3, [S

    fill-array-data v2, :array_150

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    new-array v2, v3, [S

    fill-array-data v2, :array_151

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    .line 212
    new-array v2, v3, [S

    fill-array-data v2, :array_152

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    new-array v2, v3, [S

    fill-array-data v2, :array_153

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    new-array v2, v3, [S

    fill-array-data v2, :array_154

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    new-array v2, v3, [S

    fill-array-data v2, :array_155

    aput-object v2, v0, v1

    const/16 v1, 0xc0

    .line 213
    new-array v2, v3, [S

    fill-array-data v2, :array_156

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    new-array v2, v3, [S

    fill-array-data v2, :array_157

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    new-array v2, v3, [S

    fill-array-data v2, :array_158

    aput-object v2, v0, v1

    const/16 v1, 0xc3

    new-array v2, v3, [S

    fill-array-data v2, :array_159

    aput-object v2, v0, v1

    const/16 v1, 0xc4

    .line 214
    new-array v2, v3, [S

    fill-array-data v2, :array_15a

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    new-array v2, v3, [S

    fill-array-data v2, :array_15b

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    new-array v2, v3, [S

    fill-array-data v2, :array_15c

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    new-array v2, v3, [S

    fill-array-data v2, :array_15d

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    .line 215
    new-array v2, v3, [S

    fill-array-data v2, :array_15e

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    new-array v2, v3, [S

    fill-array-data v2, :array_15f

    aput-object v2, v0, v1

    const/16 v1, 0xca

    .line 216
    new-array v2, v3, [S

    fill-array-data v2, :array_160

    aput-object v2, v0, v1

    const/16 v1, 0xcb

    new-array v2, v3, [S

    fill-array-data v2, :array_161

    aput-object v2, v0, v1

    const/16 v1, 0xcc

    .line 217
    new-array v2, v3, [S

    fill-array-data v2, :array_162

    aput-object v2, v0, v1

    const/16 v1, 0xcd

    .line 218
    new-array v2, v3, [S

    fill-array-data v2, :array_163

    aput-object v2, v0, v1

    const/16 v1, 0xce

    .line 219
    new-array v2, v3, [S

    fill-array-data v2, :array_164

    aput-object v2, v0, v1

    const/16 v1, 0xcf

    new-array v2, v3, [S

    fill-array-data v2, :array_165

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    .line 220
    new-array v2, v3, [S

    fill-array-data v2, :array_166

    aput-object v2, v0, v1

    const/16 v1, 0xd1

    new-array v2, v3, [S

    fill-array-data v2, :array_167

    aput-object v2, v0, v1

    const/16 v1, 0xd2

    .line 221
    new-array v2, v3, [S

    fill-array-data v2, :array_168

    aput-object v2, v0, v1

    const/16 v1, 0xd3

    .line 222
    new-array v2, v3, [S

    fill-array-data v2, :array_169

    aput-object v2, v0, v1

    const/16 v1, 0xd4

    .line 223
    new-array v2, v3, [S

    fill-array-data v2, :array_16a

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    .line 224
    new-array v2, v3, [S

    fill-array-data v2, :array_16b

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    .line 225
    new-array v2, v3, [S

    fill-array-data v2, :array_16c

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    .line 226
    new-array v2, v3, [S

    fill-array-data v2, :array_16d

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    .line 227
    new-array v2, v3, [S

    fill-array-data v2, :array_16e

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    .line 228
    new-array v2, v3, [S

    fill-array-data v2, :array_16f

    aput-object v2, v0, v1

    const/16 v1, 0xda

    .line 229
    new-array v2, v3, [S

    fill-array-data v2, :array_170

    aput-object v2, v0, v1

    const/16 v1, 0xdb

    .line 230
    new-array v2, v3, [S

    fill-array-data v2, :array_171

    aput-object v2, v0, v1

    const/16 v1, 0xdc

    .line 231
    new-array v2, v3, [S

    fill-array-data v2, :array_172

    aput-object v2, v0, v1

    const/16 v1, 0xdd

    new-array v2, v3, [S

    fill-array-data v2, :array_173

    aput-object v2, v0, v1

    const/16 v1, 0xde

    new-array v2, v3, [S

    fill-array-data v2, :array_174

    aput-object v2, v0, v1

    const/16 v1, 0xdf

    new-array v2, v3, [S

    fill-array-data v2, :array_175

    aput-object v2, v0, v1

    const/16 v1, 0xe0

    .line 232
    new-array v2, v3, [S

    fill-array-data v2, :array_176

    aput-object v2, v0, v1

    const/16 v1, 0xe1

    new-array v2, v3, [S

    fill-array-data v2, :array_177

    aput-object v2, v0, v1

    const/16 v1, 0xe2

    new-array v2, v3, [S

    fill-array-data v2, :array_178

    aput-object v2, v0, v1

    const/16 v1, 0xe3

    new-array v2, v3, [S

    fill-array-data v2, :array_179

    aput-object v2, v0, v1

    const/16 v1, 0xe4

    .line 233
    new-array v2, v3, [S

    fill-array-data v2, :array_17a

    aput-object v2, v0, v1

    const/16 v1, 0xe5

    new-array v2, v3, [S

    fill-array-data v2, :array_17b

    aput-object v2, v0, v1

    const/16 v1, 0xe6

    new-array v2, v3, [S

    fill-array-data v2, :array_17c

    aput-object v2, v0, v1

    const/16 v1, 0xe7

    new-array v2, v3, [S

    fill-array-data v2, :array_17d

    aput-object v2, v0, v1

    const/16 v1, 0xe8

    .line 234
    new-array v2, v3, [S

    fill-array-data v2, :array_17e

    aput-object v2, v0, v1

    const/16 v1, 0xe9

    new-array v2, v3, [S

    fill-array-data v2, :array_17f

    aput-object v2, v0, v1

    const/16 v1, 0xea

    new-array v2, v3, [S

    fill-array-data v2, :array_180

    aput-object v2, v0, v1

    const/16 v1, 0xeb

    new-array v2, v3, [S

    fill-array-data v2, :array_181

    aput-object v2, v0, v1

    const/16 v1, 0xec

    .line 235
    new-array v2, v3, [S

    fill-array-data v2, :array_182

    aput-object v2, v0, v1

    const/16 v1, 0xed

    new-array v2, v3, [S

    fill-array-data v2, :array_183

    aput-object v2, v0, v1

    const/16 v1, 0xee

    new-array v2, v3, [S

    fill-array-data v2, :array_184

    aput-object v2, v0, v1

    const/16 v1, 0xef

    new-array v2, v3, [S

    fill-array-data v2, :array_185

    aput-object v2, v0, v1

    const/16 v1, 0xf0

    .line 236
    new-array v2, v3, [S

    fill-array-data v2, :array_186

    aput-object v2, v0, v1

    const/16 v1, 0xf1

    new-array v2, v3, [S

    fill-array-data v2, :array_187

    aput-object v2, v0, v1

    const/16 v1, 0xf2

    new-array v2, v3, [S

    fill-array-data v2, :array_188

    aput-object v2, v0, v1

    const/16 v1, 0xf3

    new-array v2, v3, [S

    fill-array-data v2, :array_189

    aput-object v2, v0, v1

    const/16 v1, 0xf4

    .line 237
    new-array v2, v3, [S

    fill-array-data v2, :array_18a

    aput-object v2, v0, v1

    const/16 v1, 0xf5

    new-array v2, v3, [S

    fill-array-data v2, :array_18b

    aput-object v2, v0, v1

    const/16 v1, 0xf6

    new-array v2, v3, [S

    fill-array-data v2, :array_18c

    aput-object v2, v0, v1

    const/16 v1, 0xf7

    new-array v2, v3, [S

    fill-array-data v2, :array_18d

    aput-object v2, v0, v1

    const/16 v1, 0xf8

    .line 238
    new-array v2, v3, [S

    fill-array-data v2, :array_18e

    aput-object v2, v0, v1

    const/16 v1, 0xf9

    new-array v2, v3, [S

    fill-array-data v2, :array_18f

    aput-object v2, v0, v1

    const/16 v1, 0xfa

    new-array v2, v3, [S

    fill-array-data v2, :array_190

    aput-object v2, v0, v1

    const/16 v1, 0xfb

    new-array v2, v3, [S

    fill-array-data v2, :array_191

    aput-object v2, v0, v1

    const/16 v1, 0xfc

    .line 239
    new-array v2, v3, [S

    fill-array-data v2, :array_192

    aput-object v2, v0, v1

    const/16 v1, 0xfd

    new-array v2, v3, [S

    fill-array-data v2, :array_193

    aput-object v2, v0, v1

    const/16 v1, 0xfe

    new-array v2, v3, [S

    fill-array-data v2, :array_194

    aput-object v2, v0, v1

    const/16 v1, 0xff

    new-array v2, v3, [S

    fill-array-data v2, :array_195

    aput-object v2, v0, v1

    const/16 v1, 0x100

    .line 240
    new-array v2, v3, [S

    fill-array-data v2, :array_196

    aput-object v2, v0, v1

    const/16 v1, 0x101

    new-array v2, v3, [S

    fill-array-data v2, :array_197

    aput-object v2, v0, v1

    const/16 v1, 0x102

    new-array v2, v3, [S

    fill-array-data v2, :array_198

    aput-object v2, v0, v1

    const/16 v1, 0x103

    new-array v2, v3, [S

    fill-array-data v2, :array_199

    aput-object v2, v0, v1

    const/16 v1, 0x104

    .line 241
    new-array v2, v3, [S

    fill-array-data v2, :array_19a

    aput-object v2, v0, v1

    const/16 v1, 0x105

    new-array v2, v3, [S

    fill-array-data v2, :array_19b

    aput-object v2, v0, v1

    const/16 v1, 0x106

    new-array v2, v3, [S

    fill-array-data v2, :array_19c

    aput-object v2, v0, v1

    const/16 v1, 0x107

    new-array v2, v3, [S

    fill-array-data v2, :array_19d

    aput-object v2, v0, v1

    const/16 v1, 0x108

    .line 242
    new-array v2, v3, [S

    fill-array-data v2, :array_19e

    aput-object v2, v0, v1

    const/16 v1, 0x109

    new-array v2, v3, [S

    fill-array-data v2, :array_19f

    aput-object v2, v0, v1

    const/16 v1, 0x10a

    new-array v2, v3, [S

    fill-array-data v2, :array_1a0

    aput-object v2, v0, v1

    const/16 v1, 0x10b

    new-array v2, v3, [S

    fill-array-data v2, :array_1a1

    aput-object v2, v0, v1

    const/16 v1, 0x10c

    .line 243
    new-array v2, v3, [S

    fill-array-data v2, :array_1a2

    aput-object v2, v0, v1

    const/16 v1, 0x10d

    new-array v2, v3, [S

    fill-array-data v2, :array_1a3

    aput-object v2, v0, v1

    const/16 v1, 0x10e

    new-array v2, v3, [S

    fill-array-data v2, :array_1a4

    aput-object v2, v0, v1

    const/16 v1, 0x10f

    new-array v2, v3, [S

    fill-array-data v2, :array_1a5

    aput-object v2, v0, v1

    const/16 v1, 0x110

    .line 244
    new-array v2, v3, [S

    fill-array-data v2, :array_1a6

    aput-object v2, v0, v1

    const/16 v1, 0x111

    new-array v2, v3, [S

    fill-array-data v2, :array_1a7

    aput-object v2, v0, v1

    const/16 v1, 0x112

    new-array v2, v3, [S

    fill-array-data v2, :array_1a8

    aput-object v2, v0, v1

    const/16 v1, 0x113

    new-array v2, v3, [S

    fill-array-data v2, :array_1a9

    aput-object v2, v0, v1

    const/16 v1, 0x114

    .line 245
    new-array v2, v3, [S

    fill-array-data v2, :array_1aa

    aput-object v2, v0, v1

    const/16 v1, 0x115

    new-array v2, v3, [S

    fill-array-data v2, :array_1ab

    aput-object v2, v0, v1

    const/16 v1, 0x116

    new-array v2, v3, [S

    fill-array-data v2, :array_1ac

    aput-object v2, v0, v1

    const/16 v1, 0x117

    new-array v2, v3, [S

    fill-array-data v2, :array_1ad

    aput-object v2, v0, v1

    const/16 v1, 0x118

    .line 246
    new-array v2, v3, [S

    fill-array-data v2, :array_1ae

    aput-object v2, v0, v1

    const/16 v1, 0x119

    new-array v2, v3, [S

    fill-array-data v2, :array_1af

    aput-object v2, v0, v1

    const/16 v1, 0x11a

    new-array v2, v3, [S

    fill-array-data v2, :array_1b0

    aput-object v2, v0, v1

    const/16 v1, 0x11b

    new-array v2, v3, [S

    fill-array-data v2, :array_1b1

    aput-object v2, v0, v1

    const/16 v1, 0x11c

    .line 247
    new-array v2, v3, [S

    fill-array-data v2, :array_1b2

    aput-object v2, v0, v1

    const/16 v1, 0x11d

    new-array v2, v3, [S

    fill-array-data v2, :array_1b3

    aput-object v2, v0, v1

    const/16 v1, 0x11e

    new-array v2, v3, [S

    fill-array-data v2, :array_1b4

    aput-object v2, v0, v1

    const/16 v1, 0x11f

    new-array v2, v3, [S

    fill-array-data v2, :array_1b5

    aput-object v2, v0, v1

    const/16 v1, 0x120

    .line 248
    new-array v2, v3, [S

    fill-array-data v2, :array_1b6

    aput-object v2, v0, v1

    const/16 v1, 0x121

    new-array v2, v3, [S

    fill-array-data v2, :array_1b7

    aput-object v2, v0, v1

    const/16 v1, 0x122

    new-array v2, v3, [S

    fill-array-data v2, :array_1b8

    aput-object v2, v0, v1

    const/16 v1, 0x123

    new-array v2, v3, [S

    fill-array-data v2, :array_1b9

    aput-object v2, v0, v1

    const/16 v1, 0x124

    .line 249
    new-array v2, v3, [S

    fill-array-data v2, :array_1ba

    aput-object v2, v0, v1

    const/16 v1, 0x125

    new-array v2, v3, [S

    fill-array-data v2, :array_1bb

    aput-object v2, v0, v1

    const/16 v1, 0x126

    new-array v2, v3, [S

    fill-array-data v2, :array_1bc

    aput-object v2, v0, v1

    const/16 v1, 0x127

    new-array v2, v3, [S

    fill-array-data v2, :array_1bd

    aput-object v2, v0, v1

    const/16 v1, 0x128

    .line 250
    new-array v2, v3, [S

    fill-array-data v2, :array_1be

    aput-object v2, v0, v1

    const/16 v1, 0x129

    new-array v2, v3, [S

    fill-array-data v2, :array_1bf

    aput-object v2, v0, v1

    const/16 v1, 0x12a

    new-array v2, v3, [S

    fill-array-data v2, :array_1c0

    aput-object v2, v0, v1

    const/16 v1, 0x12b

    new-array v2, v3, [S

    fill-array-data v2, :array_1c1

    aput-object v2, v0, v1

    const/16 v1, 0x12c

    .line 251
    new-array v2, v3, [S

    fill-array-data v2, :array_1c2

    aput-object v2, v0, v1

    const/16 v1, 0x12d

    new-array v2, v3, [S

    fill-array-data v2, :array_1c3

    aput-object v2, v0, v1

    const/16 v1, 0x12e

    new-array v2, v3, [S

    fill-array-data v2, :array_1c4

    aput-object v2, v0, v1

    const/16 v1, 0x12f

    new-array v2, v3, [S

    fill-array-data v2, :array_1c5

    aput-object v2, v0, v1

    const/16 v1, 0x130

    .line 252
    new-array v2, v3, [S

    fill-array-data v2, :array_1c6

    aput-object v2, v0, v1

    const/16 v1, 0x131

    new-array v2, v3, [S

    fill-array-data v2, :array_1c7

    aput-object v2, v0, v1

    const/16 v1, 0x132

    new-array v2, v3, [S

    fill-array-data v2, :array_1c8

    aput-object v2, v0, v1

    const/16 v1, 0x133

    new-array v2, v3, [S

    fill-array-data v2, :array_1c9

    aput-object v2, v0, v1

    const/16 v1, 0x134

    .line 253
    new-array v2, v3, [S

    fill-array-data v2, :array_1ca

    aput-object v2, v0, v1

    const/16 v1, 0x135

    new-array v2, v3, [S

    fill-array-data v2, :array_1cb

    aput-object v2, v0, v1

    const/16 v1, 0x136

    new-array v2, v3, [S

    fill-array-data v2, :array_1cc

    aput-object v2, v0, v1

    const/16 v1, 0x137

    new-array v2, v3, [S

    fill-array-data v2, :array_1cd

    aput-object v2, v0, v1

    const/16 v1, 0x138

    .line 254
    new-array v2, v3, [S

    fill-array-data v2, :array_1ce

    aput-object v2, v0, v1

    const/16 v1, 0x139

    new-array v2, v3, [S

    fill-array-data v2, :array_1cf

    aput-object v2, v0, v1

    const/16 v1, 0x13a

    new-array v2, v3, [S

    fill-array-data v2, :array_1d0

    aput-object v2, v0, v1

    const/16 v1, 0x13b

    new-array v2, v3, [S

    fill-array-data v2, :array_1d1

    aput-object v2, v0, v1

    const/16 v1, 0x13c

    .line 255
    new-array v2, v3, [S

    fill-array-data v2, :array_1d2

    aput-object v2, v0, v1

    const/16 v1, 0x13d

    new-array v2, v3, [S

    fill-array-data v2, :array_1d3

    aput-object v2, v0, v1

    const/16 v1, 0x13e

    new-array v2, v3, [S

    fill-array-data v2, :array_1d4

    aput-object v2, v0, v1

    const/16 v1, 0x13f

    new-array v2, v3, [S

    fill-array-data v2, :array_1d5

    aput-object v2, v0, v1

    const/16 v1, 0x140

    .line 256
    new-array v2, v3, [S

    fill-array-data v2, :array_1d6

    aput-object v2, v0, v1

    const/16 v1, 0x141

    new-array v2, v3, [S

    fill-array-data v2, :array_1d7

    aput-object v2, v0, v1

    const/16 v1, 0x142

    new-array v2, v3, [S

    fill-array-data v2, :array_1d8

    aput-object v2, v0, v1

    const/16 v1, 0x143

    new-array v2, v3, [S

    fill-array-data v2, :array_1d9

    aput-object v2, v0, v1

    const/16 v1, 0x144

    .line 257
    new-array v2, v3, [S

    fill-array-data v2, :array_1da

    aput-object v2, v0, v1

    const/16 v1, 0x145

    new-array v2, v3, [S

    fill-array-data v2, :array_1db

    aput-object v2, v0, v1

    const/16 v1, 0x146

    new-array v2, v3, [S

    fill-array-data v2, :array_1dc

    aput-object v2, v0, v1

    const/16 v1, 0x147

    new-array v2, v3, [S

    fill-array-data v2, :array_1dd

    aput-object v2, v0, v1

    const/16 v1, 0x148

    .line 258
    new-array v2, v3, [S

    fill-array-data v2, :array_1de

    aput-object v2, v0, v1

    const/16 v1, 0x149

    new-array v2, v3, [S

    fill-array-data v2, :array_1df

    aput-object v2, v0, v1

    const/16 v1, 0x14a

    new-array v2, v3, [S

    fill-array-data v2, :array_1e0

    aput-object v2, v0, v1

    const/16 v1, 0x14b

    new-array v2, v3, [S

    fill-array-data v2, :array_1e1

    aput-object v2, v0, v1

    const/16 v1, 0x14c

    .line 259
    new-array v2, v3, [S

    fill-array-data v2, :array_1e2

    aput-object v2, v0, v1

    const/16 v1, 0x14d

    new-array v2, v3, [S

    fill-array-data v2, :array_1e3

    aput-object v2, v0, v1

    const/16 v1, 0x14e

    new-array v2, v3, [S

    fill-array-data v2, :array_1e4

    aput-object v2, v0, v1

    const/16 v1, 0x14f

    new-array v2, v3, [S

    fill-array-data v2, :array_1e5

    aput-object v2, v0, v1

    const/16 v1, 0x150

    .line 260
    new-array v2, v3, [S

    fill-array-data v2, :array_1e6

    aput-object v2, v0, v1

    const/16 v1, 0x151

    new-array v2, v3, [S

    fill-array-data v2, :array_1e7

    aput-object v2, v0, v1

    const/16 v1, 0x152

    new-array v2, v3, [S

    fill-array-data v2, :array_1e8

    aput-object v2, v0, v1

    const/16 v1, 0x153

    new-array v2, v3, [S

    fill-array-data v2, :array_1e9

    aput-object v2, v0, v1

    const/16 v1, 0x154

    .line 261
    new-array v2, v3, [S

    fill-array-data v2, :array_1ea

    aput-object v2, v0, v1

    const/16 v1, 0x155

    new-array v2, v3, [S

    fill-array-data v2, :array_1eb

    aput-object v2, v0, v1

    const/16 v1, 0x156

    new-array v2, v3, [S

    fill-array-data v2, :array_1ec

    aput-object v2, v0, v1

    const/16 v1, 0x157

    new-array v2, v3, [S

    fill-array-data v2, :array_1ed

    aput-object v2, v0, v1

    const/16 v1, 0x158

    .line 262
    new-array v2, v3, [S

    fill-array-data v2, :array_1ee

    aput-object v2, v0, v1

    const/16 v1, 0x159

    new-array v2, v3, [S

    fill-array-data v2, :array_1ef

    aput-object v2, v0, v1

    const/16 v1, 0x15a

    new-array v2, v3, [S

    fill-array-data v2, :array_1f0

    aput-object v2, v0, v1

    const/16 v1, 0x15b

    new-array v2, v3, [S

    fill-array-data v2, :array_1f1

    aput-object v2, v0, v1

    const/16 v1, 0x15c

    .line 263
    new-array v2, v3, [S

    fill-array-data v2, :array_1f2

    aput-object v2, v0, v1

    const/16 v1, 0x15d

    new-array v2, v3, [S

    fill-array-data v2, :array_1f3

    aput-object v2, v0, v1

    const/16 v1, 0x15e

    new-array v2, v3, [S

    fill-array-data v2, :array_1f4

    aput-object v2, v0, v1

    const/16 v1, 0x15f

    new-array v2, v3, [S

    fill-array-data v2, :array_1f5

    aput-object v2, v0, v1

    const/16 v1, 0x160

    .line 264
    new-array v2, v3, [S

    fill-array-data v2, :array_1f6

    aput-object v2, v0, v1

    const/16 v1, 0x161

    new-array v2, v3, [S

    fill-array-data v2, :array_1f7

    aput-object v2, v0, v1

    const/16 v1, 0x162

    new-array v2, v3, [S

    fill-array-data v2, :array_1f8

    aput-object v2, v0, v1

    const/16 v1, 0x163

    new-array v2, v3, [S

    fill-array-data v2, :array_1f9

    aput-object v2, v0, v1

    const/16 v1, 0x164

    .line 265
    new-array v2, v3, [S

    fill-array-data v2, :array_1fa

    aput-object v2, v0, v1

    const/16 v1, 0x165

    new-array v2, v3, [S

    fill-array-data v2, :array_1fb

    aput-object v2, v0, v1

    const/16 v1, 0x166

    new-array v2, v3, [S

    fill-array-data v2, :array_1fc

    aput-object v2, v0, v1

    const/16 v1, 0x167

    new-array v2, v3, [S

    fill-array-data v2, :array_1fd

    aput-object v2, v0, v1

    const/16 v1, 0x168

    .line 266
    new-array v2, v3, [S

    fill-array-data v2, :array_1fe

    aput-object v2, v0, v1

    const/16 v1, 0x169

    new-array v2, v3, [S

    fill-array-data v2, :array_1ff

    aput-object v2, v0, v1

    const/16 v1, 0x16a

    new-array v2, v3, [S

    fill-array-data v2, :array_200

    aput-object v2, v0, v1

    const/16 v1, 0x16b

    new-array v2, v3, [S

    fill-array-data v2, :array_201

    aput-object v2, v0, v1

    const/16 v1, 0x16c

    .line 267
    new-array v2, v3, [S

    fill-array-data v2, :array_202

    aput-object v2, v0, v1

    const/16 v1, 0x16d

    new-array v2, v3, [S

    fill-array-data v2, :array_203

    aput-object v2, v0, v1

    const/16 v1, 0x16e

    new-array v2, v3, [S

    fill-array-data v2, :array_204

    aput-object v2, v0, v1

    const/16 v1, 0x16f

    new-array v2, v3, [S

    fill-array-data v2, :array_205

    aput-object v2, v0, v1

    const/16 v1, 0x170

    .line 268
    new-array v2, v3, [S

    fill-array-data v2, :array_206

    aput-object v2, v0, v1

    const/16 v1, 0x171

    new-array v2, v3, [S

    fill-array-data v2, :array_207

    aput-object v2, v0, v1

    const/16 v1, 0x172

    new-array v2, v3, [S

    fill-array-data v2, :array_208

    aput-object v2, v0, v1

    const/16 v1, 0x173

    new-array v2, v3, [S

    fill-array-data v2, :array_209

    aput-object v2, v0, v1

    const/16 v1, 0x174

    .line 269
    new-array v2, v3, [S

    fill-array-data v2, :array_20a

    aput-object v2, v0, v1

    const/16 v1, 0x175

    new-array v2, v3, [S

    fill-array-data v2, :array_20b

    aput-object v2, v0, v1

    const/16 v1, 0x176

    new-array v2, v3, [S

    fill-array-data v2, :array_20c

    aput-object v2, v0, v1

    const/16 v1, 0x177

    new-array v2, v3, [S

    fill-array-data v2, :array_20d

    aput-object v2, v0, v1

    const/16 v1, 0x178

    .line 270
    new-array v2, v3, [S

    fill-array-data v2, :array_20e

    aput-object v2, v0, v1

    const/16 v1, 0x179

    new-array v2, v3, [S

    fill-array-data v2, :array_20f

    aput-object v2, v0, v1

    const/16 v1, 0x17a

    new-array v2, v3, [S

    fill-array-data v2, :array_210

    aput-object v2, v0, v1

    const/16 v1, 0x17b

    new-array v2, v3, [S

    fill-array-data v2, :array_211

    aput-object v2, v0, v1

    const/16 v1, 0x17c

    .line 271
    new-array v2, v3, [S

    fill-array-data v2, :array_212

    aput-object v2, v0, v1

    const/16 v1, 0x17d

    new-array v2, v3, [S

    fill-array-data v2, :array_213

    aput-object v2, v0, v1

    const/16 v1, 0x17e

    new-array v2, v3, [S

    fill-array-data v2, :array_214

    aput-object v2, v0, v1

    const/16 v1, 0x17f

    new-array v2, v3, [S

    fill-array-data v2, :array_215

    aput-object v2, v0, v1

    const/16 v1, 0x180

    .line 272
    new-array v2, v3, [S

    fill-array-data v2, :array_216

    aput-object v2, v0, v1

    const/16 v1, 0x181

    new-array v2, v3, [S

    fill-array-data v2, :array_217

    aput-object v2, v0, v1

    const/16 v1, 0x182

    new-array v2, v3, [S

    fill-array-data v2, :array_218

    aput-object v2, v0, v1

    const/16 v1, 0x183

    new-array v2, v3, [S

    fill-array-data v2, :array_219

    aput-object v2, v0, v1

    const/16 v1, 0x184

    .line 273
    new-array v2, v3, [S

    fill-array-data v2, :array_21a

    aput-object v2, v0, v1

    const/16 v1, 0x185

    new-array v2, v3, [S

    fill-array-data v2, :array_21b

    aput-object v2, v0, v1

    const/16 v1, 0x186

    new-array v2, v3, [S

    fill-array-data v2, :array_21c

    aput-object v2, v0, v1

    const/16 v1, 0x187

    new-array v2, v3, [S

    fill-array-data v2, :array_21d

    aput-object v2, v0, v1

    const/16 v1, 0x188

    .line 274
    new-array v2, v3, [S

    fill-array-data v2, :array_21e

    aput-object v2, v0, v1

    const/16 v1, 0x189

    new-array v2, v3, [S

    fill-array-data v2, :array_21f

    aput-object v2, v0, v1

    const/16 v1, 0x18a

    new-array v2, v3, [S

    fill-array-data v2, :array_220

    aput-object v2, v0, v1

    const/16 v1, 0x18b

    new-array v2, v3, [S

    fill-array-data v2, :array_221

    aput-object v2, v0, v1

    const/16 v1, 0x18c

    .line 275
    new-array v2, v3, [S

    fill-array-data v2, :array_222

    aput-object v2, v0, v1

    const/16 v1, 0x18d

    new-array v2, v3, [S

    fill-array-data v2, :array_223

    aput-object v2, v0, v1

    const/16 v1, 0x18e

    new-array v2, v3, [S

    fill-array-data v2, :array_224

    aput-object v2, v0, v1

    const/16 v1, 0x18f

    new-array v2, v3, [S

    fill-array-data v2, :array_225

    aput-object v2, v0, v1

    const/16 v1, 0x190

    .line 276
    new-array v2, v3, [S

    fill-array-data v2, :array_226

    aput-object v2, v0, v1

    const/16 v1, 0x191

    new-array v2, v3, [S

    fill-array-data v2, :array_227

    aput-object v2, v0, v1

    const/16 v1, 0x192

    new-array v2, v3, [S

    fill-array-data v2, :array_228

    aput-object v2, v0, v1

    const/16 v1, 0x193

    new-array v2, v3, [S

    fill-array-data v2, :array_229

    aput-object v2, v0, v1

    const/16 v1, 0x194

    .line 277
    new-array v2, v3, [S

    fill-array-data v2, :array_22a

    aput-object v2, v0, v1

    const/16 v1, 0x195

    new-array v2, v3, [S

    fill-array-data v2, :array_22b

    aput-object v2, v0, v1

    const/16 v1, 0x196

    new-array v2, v3, [S

    fill-array-data v2, :array_22c

    aput-object v2, v0, v1

    const/16 v1, 0x197

    new-array v2, v3, [S

    fill-array-data v2, :array_22d

    aput-object v2, v0, v1

    const/16 v1, 0x198

    .line 278
    new-array v2, v3, [S

    fill-array-data v2, :array_22e

    aput-object v2, v0, v1

    const/16 v1, 0x199

    new-array v2, v3, [S

    fill-array-data v2, :array_22f

    aput-object v2, v0, v1

    const/16 v1, 0x19a

    new-array v2, v3, [S

    fill-array-data v2, :array_230

    aput-object v2, v0, v1

    const/16 v1, 0x19b

    new-array v2, v3, [S

    fill-array-data v2, :array_231

    aput-object v2, v0, v1

    const/16 v1, 0x19c

    .line 279
    new-array v2, v3, [S

    fill-array-data v2, :array_232

    aput-object v2, v0, v1

    const/16 v1, 0x19d

    new-array v2, v3, [S

    fill-array-data v2, :array_233

    aput-object v2, v0, v1

    const/16 v1, 0x19e

    new-array v2, v3, [S

    fill-array-data v2, :array_234

    aput-object v2, v0, v1

    const/16 v1, 0x19f

    new-array v2, v3, [S

    fill-array-data v2, :array_235

    aput-object v2, v0, v1

    const/16 v1, 0x1a0

    .line 280
    new-array v2, v3, [S

    fill-array-data v2, :array_236

    aput-object v2, v0, v1

    const/16 v1, 0x1a1

    new-array v2, v3, [S

    fill-array-data v2, :array_237

    aput-object v2, v0, v1

    const/16 v1, 0x1a2

    new-array v2, v3, [S

    fill-array-data v2, :array_238

    aput-object v2, v0, v1

    const/16 v1, 0x1a3

    new-array v2, v3, [S

    fill-array-data v2, :array_239

    aput-object v2, v0, v1

    const/16 v1, 0x1a4

    .line 281
    new-array v2, v3, [S

    fill-array-data v2, :array_23a

    aput-object v2, v0, v1

    const/16 v1, 0x1a5

    new-array v2, v3, [S

    fill-array-data v2, :array_23b

    aput-object v2, v0, v1

    const/16 v1, 0x1a6

    new-array v2, v3, [S

    fill-array-data v2, :array_23c

    aput-object v2, v0, v1

    const/16 v1, 0x1a7

    new-array v2, v3, [S

    fill-array-data v2, :array_23d

    aput-object v2, v0, v1

    const/16 v1, 0x1a8

    .line 282
    new-array v2, v3, [S

    fill-array-data v2, :array_23e

    aput-object v2, v0, v1

    const/16 v1, 0x1a9

    new-array v2, v3, [S

    fill-array-data v2, :array_23f

    aput-object v2, v0, v1

    const/16 v1, 0x1aa

    new-array v2, v3, [S

    fill-array-data v2, :array_240

    aput-object v2, v0, v1

    const/16 v1, 0x1ab

    new-array v2, v3, [S

    fill-array-data v2, :array_241

    aput-object v2, v0, v1

    const/16 v1, 0x1ac

    .line 283
    new-array v2, v3, [S

    fill-array-data v2, :array_242

    aput-object v2, v0, v1

    const/16 v1, 0x1ad

    new-array v2, v3, [S

    fill-array-data v2, :array_243

    aput-object v2, v0, v1

    const/16 v1, 0x1ae

    new-array v2, v3, [S

    fill-array-data v2, :array_244

    aput-object v2, v0, v1

    const/16 v1, 0x1af

    new-array v2, v3, [S

    fill-array-data v2, :array_245

    aput-object v2, v0, v1

    const/16 v1, 0x1b0

    .line 284
    new-array v2, v3, [S

    fill-array-data v2, :array_246

    aput-object v2, v0, v1

    const/16 v1, 0x1b1

    new-array v2, v3, [S

    fill-array-data v2, :array_247

    aput-object v2, v0, v1

    const/16 v1, 0x1b2

    new-array v2, v3, [S

    fill-array-data v2, :array_248

    aput-object v2, v0, v1

    const/16 v1, 0x1b3

    new-array v2, v3, [S

    fill-array-data v2, :array_249

    aput-object v2, v0, v1

    const/16 v1, 0x1b4

    .line 285
    new-array v2, v3, [S

    fill-array-data v2, :array_24a

    aput-object v2, v0, v1

    const/16 v1, 0x1b5

    new-array v2, v3, [S

    fill-array-data v2, :array_24b

    aput-object v2, v0, v1

    const/16 v1, 0x1b6

    new-array v2, v3, [S

    fill-array-data v2, :array_24c

    aput-object v2, v0, v1

    const/16 v1, 0x1b7

    new-array v2, v3, [S

    fill-array-data v2, :array_24d

    aput-object v2, v0, v1

    const/16 v1, 0x1b8

    .line 286
    new-array v2, v3, [S

    fill-array-data v2, :array_24e

    aput-object v2, v0, v1

    const/16 v1, 0x1b9

    new-array v2, v3, [S

    fill-array-data v2, :array_24f

    aput-object v2, v0, v1

    const/16 v1, 0x1ba

    new-array v2, v3, [S

    fill-array-data v2, :array_250

    aput-object v2, v0, v1

    const/16 v1, 0x1bb

    new-array v2, v3, [S

    fill-array-data v2, :array_251

    aput-object v2, v0, v1

    const/16 v1, 0x1bc

    .line 287
    new-array v2, v3, [S

    fill-array-data v2, :array_252

    aput-object v2, v0, v1

    const/16 v1, 0x1bd

    new-array v2, v3, [S

    fill-array-data v2, :array_253

    aput-object v2, v0, v1

    const/16 v1, 0x1be

    new-array v2, v3, [S

    fill-array-data v2, :array_254

    aput-object v2, v0, v1

    const/16 v1, 0x1bf

    new-array v2, v3, [S

    fill-array-data v2, :array_255

    aput-object v2, v0, v1

    const/16 v1, 0x1c0

    .line 288
    new-array v2, v3, [S

    fill-array-data v2, :array_256

    aput-object v2, v0, v1

    const/16 v1, 0x1c1

    new-array v2, v3, [S

    fill-array-data v2, :array_257

    aput-object v2, v0, v1

    const/16 v1, 0x1c2

    new-array v2, v3, [S

    fill-array-data v2, :array_258

    aput-object v2, v0, v1

    const/16 v1, 0x1c3

    new-array v2, v3, [S

    fill-array-data v2, :array_259

    aput-object v2, v0, v1

    const/16 v1, 0x1c4

    .line 289
    new-array v2, v3, [S

    fill-array-data v2, :array_25a

    aput-object v2, v0, v1

    const/16 v1, 0x1c5

    new-array v2, v3, [S

    fill-array-data v2, :array_25b

    aput-object v2, v0, v1

    const/16 v1, 0x1c6

    new-array v2, v3, [S

    fill-array-data v2, :array_25c

    aput-object v2, v0, v1

    const/16 v1, 0x1c7

    new-array v2, v3, [S

    fill-array-data v2, :array_25d

    aput-object v2, v0, v1

    const/16 v1, 0x1c8

    .line 290
    new-array v2, v3, [S

    fill-array-data v2, :array_25e

    aput-object v2, v0, v1

    const/16 v1, 0x1c9

    new-array v2, v3, [S

    fill-array-data v2, :array_25f

    aput-object v2, v0, v1

    const/16 v1, 0x1ca

    new-array v2, v3, [S

    fill-array-data v2, :array_260

    aput-object v2, v0, v1

    const/16 v1, 0x1cb

    new-array v2, v3, [S

    fill-array-data v2, :array_261

    aput-object v2, v0, v1

    const/16 v1, 0x1cc

    .line 291
    new-array v2, v3, [S

    fill-array-data v2, :array_262

    aput-object v2, v0, v1

    const/16 v1, 0x1cd

    new-array v2, v3, [S

    fill-array-data v2, :array_263

    aput-object v2, v0, v1

    const/16 v1, 0x1ce

    new-array v2, v3, [S

    fill-array-data v2, :array_264

    aput-object v2, v0, v1

    const/16 v1, 0x1cf

    new-array v2, v3, [S

    fill-array-data v2, :array_265

    aput-object v2, v0, v1

    const/16 v1, 0x1d0

    .line 292
    new-array v2, v3, [S

    fill-array-data v2, :array_266

    aput-object v2, v0, v1

    const/16 v1, 0x1d1

    new-array v2, v3, [S

    fill-array-data v2, :array_267

    aput-object v2, v0, v1

    const/16 v1, 0x1d2

    new-array v2, v3, [S

    fill-array-data v2, :array_268

    aput-object v2, v0, v1

    const/16 v1, 0x1d3

    new-array v2, v3, [S

    fill-array-data v2, :array_269

    aput-object v2, v0, v1

    const/16 v1, 0x1d4

    .line 293
    new-array v2, v3, [S

    fill-array-data v2, :array_26a

    aput-object v2, v0, v1

    const/16 v1, 0x1d5

    new-array v2, v3, [S

    fill-array-data v2, :array_26b

    aput-object v2, v0, v1

    const/16 v1, 0x1d6

    new-array v2, v3, [S

    fill-array-data v2, :array_26c

    aput-object v2, v0, v1

    const/16 v1, 0x1d7

    new-array v2, v3, [S

    fill-array-data v2, :array_26d

    aput-object v2, v0, v1

    const/16 v1, 0x1d8

    .line 294
    new-array v2, v3, [S

    fill-array-data v2, :array_26e

    aput-object v2, v0, v1

    const/16 v1, 0x1d9

    new-array v2, v3, [S

    fill-array-data v2, :array_26f

    aput-object v2, v0, v1

    const/16 v1, 0x1da

    new-array v2, v3, [S

    fill-array-data v2, :array_270

    aput-object v2, v0, v1

    const/16 v1, 0x1db

    new-array v2, v3, [S

    fill-array-data v2, :array_271

    aput-object v2, v0, v1

    const/16 v1, 0x1dc

    .line 295
    new-array v2, v3, [S

    fill-array-data v2, :array_272

    aput-object v2, v0, v1

    const/16 v1, 0x1dd

    new-array v2, v3, [S

    fill-array-data v2, :array_273

    aput-object v2, v0, v1

    const/16 v1, 0x1de

    new-array v2, v3, [S

    fill-array-data v2, :array_274

    aput-object v2, v0, v1

    const/16 v1, 0x1df

    new-array v2, v3, [S

    fill-array-data v2, :array_275

    aput-object v2, v0, v1

    const/16 v1, 0x1e0

    .line 296
    new-array v2, v3, [S

    fill-array-data v2, :array_276

    aput-object v2, v0, v1

    const/16 v1, 0x1e1

    new-array v2, v3, [S

    fill-array-data v2, :array_277

    aput-object v2, v0, v1

    const/16 v1, 0x1e2

    new-array v2, v3, [S

    fill-array-data v2, :array_278

    aput-object v2, v0, v1

    const/16 v1, 0x1e3

    new-array v2, v3, [S

    fill-array-data v2, :array_279

    aput-object v2, v0, v1

    const/16 v1, 0x1e4

    .line 297
    new-array v2, v3, [S

    fill-array-data v2, :array_27a

    aput-object v2, v0, v1

    const/16 v1, 0x1e5

    new-array v2, v3, [S

    fill-array-data v2, :array_27b

    aput-object v2, v0, v1

    const/16 v1, 0x1e6

    new-array v2, v3, [S

    fill-array-data v2, :array_27c

    aput-object v2, v0, v1

    const/16 v1, 0x1e7

    new-array v2, v3, [S

    fill-array-data v2, :array_27d

    aput-object v2, v0, v1

    const/16 v1, 0x1e8

    .line 298
    new-array v2, v3, [S

    fill-array-data v2, :array_27e

    aput-object v2, v0, v1

    const/16 v1, 0x1e9

    new-array v2, v3, [S

    fill-array-data v2, :array_27f

    aput-object v2, v0, v1

    const/16 v1, 0x1ea

    new-array v2, v3, [S

    fill-array-data v2, :array_280

    aput-object v2, v0, v1

    const/16 v1, 0x1eb

    new-array v2, v3, [S

    fill-array-data v2, :array_281

    aput-object v2, v0, v1

    const/16 v1, 0x1ec

    .line 299
    new-array v2, v3, [S

    fill-array-data v2, :array_282

    aput-object v2, v0, v1

    const/16 v1, 0x1ed

    new-array v2, v3, [S

    fill-array-data v2, :array_283

    aput-object v2, v0, v1

    const/16 v1, 0x1ee

    new-array v2, v3, [S

    fill-array-data v2, :array_284

    aput-object v2, v0, v1

    const/16 v1, 0x1ef

    new-array v2, v3, [S

    fill-array-data v2, :array_285

    aput-object v2, v0, v1

    const/16 v1, 0x1f0

    .line 300
    new-array v2, v3, [S

    fill-array-data v2, :array_286

    aput-object v2, v0, v1

    const/16 v1, 0x1f1

    new-array v2, v3, [S

    fill-array-data v2, :array_287

    aput-object v2, v0, v1

    const/16 v1, 0x1f2

    new-array v2, v3, [S

    fill-array-data v2, :array_288

    aput-object v2, v0, v1

    const/16 v1, 0x1f3

    new-array v2, v3, [S

    fill-array-data v2, :array_289

    aput-object v2, v0, v1

    const/16 v1, 0x1f4

    .line 301
    new-array v2, v3, [S

    fill-array-data v2, :array_28a

    aput-object v2, v0, v1

    const/16 v1, 0x1f5

    new-array v2, v3, [S

    fill-array-data v2, :array_28b

    aput-object v2, v0, v1

    const/16 v1, 0x1f6

    new-array v2, v3, [S

    fill-array-data v2, :array_28c

    aput-object v2, v0, v1

    const/16 v1, 0x1f7

    new-array v2, v3, [S

    fill-array-data v2, :array_28d

    aput-object v2, v0, v1

    const/16 v1, 0x1f8

    .line 302
    new-array v2, v3, [S

    fill-array-data v2, :array_28e

    aput-object v2, v0, v1

    const/16 v1, 0x1f9

    new-array v2, v3, [S

    fill-array-data v2, :array_28f

    aput-object v2, v0, v1

    const/16 v1, 0x1fa

    new-array v2, v3, [S

    fill-array-data v2, :array_290

    aput-object v2, v0, v1

    const/16 v1, 0x1fb

    new-array v2, v3, [S

    fill-array-data v2, :array_291

    aput-object v2, v0, v1

    const/16 v1, 0x1fc

    .line 303
    new-array v2, v3, [S

    fill-array-data v2, :array_292

    aput-object v2, v0, v1

    const/16 v1, 0x1fd

    new-array v2, v3, [S

    fill-array-data v2, :array_293

    aput-object v2, v0, v1

    const/16 v1, 0x1fe

    new-array v2, v3, [S

    fill-array-data v2, :array_294

    aput-object v2, v0, v1

    const/16 v1, 0x1ff

    new-array v2, v3, [S

    fill-array-data v2, :array_295

    aput-object v2, v0, v1

    .line 142
    sput-object v0, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab2:[[S

    .line 310
    const/16 v0, 0x80

    new-array v0, v0, [[S

    .line 311
    new-array v1, v3, [S

    fill-array-data v1, :array_296

    aput-object v1, v0, v4

    const/4 v1, 0x1

    new-array v2, v3, [S

    fill-array-data v2, :array_297

    aput-object v2, v0, v1

    .line 312
    new-array v1, v3, [S

    fill-array-data v1, :array_298

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [S

    fill-array-data v2, :array_299

    aput-object v2, v0, v1

    .line 313
    new-array v1, v3, [S

    fill-array-data v1, :array_29a

    aput-object v1, v0, v5

    const/4 v1, 0x5

    new-array v2, v3, [S

    fill-array-data v2, :array_29b

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [S

    fill-array-data v2, :array_29c

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [S

    fill-array-data v2, :array_29d

    aput-object v2, v0, v1

    .line 314
    new-array v1, v3, [S

    fill-array-data v1, :array_29e

    aput-object v1, v0, v7

    const/16 v1, 0x9

    new-array v2, v3, [S

    fill-array-data v2, :array_29f

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_2a0

    aput-object v1, v0, v6

    const/16 v1, 0xb

    new-array v2, v3, [S

    fill-array-data v2, :array_2a1

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 315
    new-array v2, v3, [S

    fill-array-data v2, :array_2a2

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [S

    fill-array-data v2, :array_2a3

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v3, [S

    fill-array-data v2, :array_2a4

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [S

    fill-array-data v2, :array_2a5

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 316
    new-array v2, v3, [S

    fill-array-data v2, :array_2a6

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [S

    fill-array-data v2, :array_2a7

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v3, [S

    fill-array-data v2, :array_2a8

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v3, [S

    fill-array-data v2, :array_2a9

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 317
    new-array v2, v3, [S

    fill-array-data v2, :array_2aa

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v3, [S

    fill-array-data v2, :array_2ab

    aput-object v2, v0, v1

    const/16 v1, 0x16

    new-array v2, v3, [S

    fill-array-data v2, :array_2ac

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v3, [S

    fill-array-data v2, :array_2ad

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 318
    new-array v2, v3, [S

    fill-array-data v2, :array_2ae

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v3, [S

    fill-array-data v2, :array_2af

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v3, [S

    fill-array-data v2, :array_2b0

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v3, [S

    fill-array-data v2, :array_2b1

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 319
    new-array v2, v3, [S

    fill-array-data v2, :array_2b2

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v3, [S

    fill-array-data v2, :array_2b3

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v3, [S

    fill-array-data v2, :array_2b4

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v3, [S

    fill-array-data v2, :array_2b5

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 320
    new-array v2, v3, [S

    fill-array-data v2, :array_2b6

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v3, [S

    fill-array-data v2, :array_2b7

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v3, [S

    fill-array-data v2, :array_2b8

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v3, [S

    fill-array-data v2, :array_2b9

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 321
    new-array v2, v3, [S

    fill-array-data v2, :array_2ba

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v3, [S

    fill-array-data v2, :array_2bb

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 322
    new-array v2, v3, [S

    fill-array-data v2, :array_2bc

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v3, [S

    fill-array-data v2, :array_2bd

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 323
    new-array v2, v3, [S

    fill-array-data v2, :array_2be

    aput-object v2, v0, v1

    const/16 v1, 0x29

    new-array v2, v3, [S

    fill-array-data v2, :array_2bf

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 324
    new-array v2, v3, [S

    fill-array-data v2, :array_2c0

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    new-array v2, v3, [S

    fill-array-data v2, :array_2c1

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 325
    new-array v2, v3, [S

    fill-array-data v2, :array_2c2

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    new-array v2, v3, [S

    fill-array-data v2, :array_2c3

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 326
    new-array v2, v3, [S

    fill-array-data v2, :array_2c4

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v3, [S

    fill-array-data v2, :array_2c5

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 327
    new-array v2, v3, [S

    fill-array-data v2, :array_2c6

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v3, [S

    fill-array-data v2, :array_2c7

    aput-object v2, v0, v1

    const/16 v1, 0x32

    new-array v2, v3, [S

    fill-array-data v2, :array_2c8

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v3, [S

    fill-array-data v2, :array_2c9

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 328
    new-array v2, v3, [S

    fill-array-data v2, :array_2ca

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v3, [S

    fill-array-data v2, :array_2cb

    aput-object v2, v0, v1

    const/16 v1, 0x36

    new-array v2, v3, [S

    fill-array-data v2, :array_2cc

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v3, [S

    fill-array-data v2, :array_2cd

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 329
    new-array v2, v3, [S

    fill-array-data v2, :array_2ce

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v3, [S

    fill-array-data v2, :array_2cf

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    .line 330
    new-array v2, v3, [S

    fill-array-data v2, :array_2d0

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v3, [S

    fill-array-data v2, :array_2d1

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 331
    new-array v2, v3, [S

    fill-array-data v2, :array_2d2

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v3, [S

    fill-array-data v2, :array_2d3

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    .line 332
    new-array v2, v3, [S

    fill-array-data v2, :array_2d4

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    new-array v2, v3, [S

    fill-array-data v2, :array_2d5

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 333
    new-array v2, v3, [S

    fill-array-data v2, :array_2d6

    aput-object v2, v0, v1

    const/16 v1, 0x41

    new-array v2, v3, [S

    fill-array-data v2, :array_2d7

    aput-object v2, v0, v1

    const/16 v1, 0x42

    new-array v2, v3, [S

    fill-array-data v2, :array_2d8

    aput-object v2, v0, v1

    const/16 v1, 0x43

    new-array v2, v3, [S

    fill-array-data v2, :array_2d9

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 334
    new-array v2, v3, [S

    fill-array-data v2, :array_2da

    aput-object v2, v0, v1

    const/16 v1, 0x45

    new-array v2, v3, [S

    fill-array-data v2, :array_2db

    aput-object v2, v0, v1

    const/16 v1, 0x46

    new-array v2, v3, [S

    fill-array-data v2, :array_2dc

    aput-object v2, v0, v1

    const/16 v1, 0x47

    new-array v2, v3, [S

    fill-array-data v2, :array_2dd

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 335
    new-array v2, v3, [S

    fill-array-data v2, :array_2de

    aput-object v2, v0, v1

    const/16 v1, 0x49

    new-array v2, v3, [S

    fill-array-data v2, :array_2df

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 336
    new-array v2, v3, [S

    fill-array-data v2, :array_2e0

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    .line 337
    new-array v2, v3, [S

    fill-array-data v2, :array_2e1

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 338
    new-array v2, v3, [S

    fill-array-data v2, :array_2e2

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    .line 339
    new-array v2, v3, [S

    fill-array-data v2, :array_2e3

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    .line 340
    new-array v2, v3, [S

    fill-array-data v2, :array_2e4

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    new-array v2, v3, [S

    fill-array-data v2, :array_2e5

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 341
    new-array v2, v3, [S

    fill-array-data v2, :array_2e6

    aput-object v2, v0, v1

    const/16 v1, 0x51

    new-array v2, v3, [S

    fill-array-data v2, :array_2e7

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 342
    new-array v2, v3, [S

    fill-array-data v2, :array_2e8

    aput-object v2, v0, v1

    const/16 v1, 0x53

    .line 343
    new-array v2, v3, [S

    fill-array-data v2, :array_2e9

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 344
    new-array v2, v3, [S

    fill-array-data v2, :array_2ea

    aput-object v2, v0, v1

    const/16 v1, 0x55

    .line 345
    new-array v2, v3, [S

    fill-array-data v2, :array_2eb

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 346
    new-array v2, v3, [S

    fill-array-data v2, :array_2ec

    aput-object v2, v0, v1

    const/16 v1, 0x57

    new-array v2, v3, [S

    fill-array-data v2, :array_2ed

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 347
    new-array v2, v3, [S

    fill-array-data v2, :array_2ee

    aput-object v2, v0, v1

    const/16 v1, 0x59

    new-array v2, v3, [S

    fill-array-data v2, :array_2ef

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 348
    new-array v2, v3, [S

    fill-array-data v2, :array_2f0

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    .line 349
    new-array v2, v3, [S

    fill-array-data v2, :array_2f1

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 350
    new-array v2, v3, [S

    fill-array-data v2, :array_2f2

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    new-array v2, v3, [S

    fill-array-data v2, :array_2f3

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    new-array v2, v3, [S

    fill-array-data v2, :array_2f4

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    new-array v2, v3, [S

    fill-array-data v2, :array_2f5

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 351
    new-array v2, v3, [S

    fill-array-data v2, :array_2f6

    aput-object v2, v0, v1

    const/16 v1, 0x61

    new-array v2, v3, [S

    fill-array-data v2, :array_2f7

    aput-object v2, v0, v1

    const/16 v1, 0x62

    new-array v2, v3, [S

    fill-array-data v2, :array_2f8

    aput-object v2, v0, v1

    const/16 v1, 0x63

    new-array v2, v3, [S

    fill-array-data v2, :array_2f9

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 352
    new-array v2, v3, [S

    fill-array-data v2, :array_2fa

    aput-object v2, v0, v1

    const/16 v1, 0x65

    .line 353
    new-array v2, v3, [S

    fill-array-data v2, :array_2fb

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 354
    new-array v2, v3, [S

    fill-array-data v2, :array_2fc

    aput-object v2, v0, v1

    const/16 v1, 0x67

    new-array v2, v3, [S

    fill-array-data v2, :array_2fd

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 355
    new-array v2, v3, [S

    fill-array-data v2, :array_2fe

    aput-object v2, v0, v1

    const/16 v1, 0x69

    new-array v2, v3, [S

    fill-array-data v2, :array_2ff

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 356
    new-array v2, v3, [S

    fill-array-data v2, :array_300

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    new-array v2, v3, [S

    fill-array-data v2, :array_301

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 357
    new-array v2, v3, [S

    fill-array-data v2, :array_302

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    .line 358
    new-array v2, v3, [S

    fill-array-data v2, :array_303

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 359
    new-array v2, v3, [S

    fill-array-data v2, :array_304

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    new-array v2, v3, [S

    fill-array-data v2, :array_305

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 360
    new-array v2, v3, [S

    fill-array-data v2, :array_306

    aput-object v2, v0, v1

    const/16 v1, 0x71

    new-array v2, v3, [S

    fill-array-data v2, :array_307

    aput-object v2, v0, v1

    const/16 v1, 0x72

    .line 361
    new-array v2, v3, [S

    fill-array-data v2, :array_308

    aput-object v2, v0, v1

    const/16 v1, 0x73

    .line 362
    new-array v2, v3, [S

    fill-array-data v2, :array_309

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 363
    new-array v2, v3, [S

    fill-array-data v2, :array_30a

    aput-object v2, v0, v1

    const/16 v1, 0x75

    .line 364
    new-array v2, v3, [S

    fill-array-data v2, :array_30b

    aput-object v2, v0, v1

    const/16 v1, 0x76

    .line 365
    new-array v2, v3, [S

    fill-array-data v2, :array_30c

    aput-object v2, v0, v1

    const/16 v1, 0x77

    .line 366
    new-array v2, v3, [S

    fill-array-data v2, :array_30d

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 367
    new-array v2, v3, [S

    fill-array-data v2, :array_30e

    aput-object v2, v0, v1

    const/16 v1, 0x79

    new-array v2, v3, [S

    fill-array-data v2, :array_30f

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    new-array v2, v3, [S

    fill-array-data v2, :array_310

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    new-array v2, v3, [S

    fill-array-data v2, :array_311

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 368
    new-array v2, v3, [S

    fill-array-data v2, :array_312

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    new-array v2, v3, [S

    fill-array-data v2, :array_313

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    new-array v2, v3, [S

    fill-array-data v2, :array_314

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    new-array v2, v3, [S

    fill-array-data v2, :array_315

    aput-object v2, v0, v1

    .line 310
    sput-object v0, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab1:[[S

    .line 371
    const/16 v0, 0xc0

    new-array v0, v0, [[S

    .line 372
    new-array v1, v3, [S

    fill-array-data v1, :array_316

    aput-object v1, v0, v4

    const/4 v1, 0x1

    new-array v2, v3, [S

    fill-array-data v2, :array_317

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_318

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [S

    fill-array-data v2, :array_319

    aput-object v2, v0, v1

    .line 373
    new-array v1, v3, [S

    fill-array-data v1, :array_31a

    aput-object v1, v0, v5

    const/4 v1, 0x5

    new-array v2, v3, [S

    fill-array-data v2, :array_31b

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [S

    fill-array-data v2, :array_31c

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [S

    fill-array-data v2, :array_31d

    aput-object v2, v0, v1

    .line 374
    new-array v1, v3, [S

    fill-array-data v1, :array_31e

    aput-object v1, v0, v7

    const/16 v1, 0x9

    new-array v2, v3, [S

    fill-array-data v2, :array_31f

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_320

    aput-object v1, v0, v6

    const/16 v1, 0xb

    new-array v2, v3, [S

    fill-array-data v2, :array_321

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 375
    new-array v2, v3, [S

    fill-array-data v2, :array_322

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [S

    fill-array-data v2, :array_323

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v3, [S

    fill-array-data v2, :array_324

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [S

    fill-array-data v2, :array_325

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 376
    new-array v2, v3, [S

    fill-array-data v2, :array_326

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [S

    fill-array-data v2, :array_327

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 377
    new-array v2, v3, [S

    fill-array-data v2, :array_328

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 378
    new-array v2, v3, [S

    fill-array-data v2, :array_329

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 379
    new-array v2, v3, [S

    fill-array-data v2, :array_32a

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 380
    new-array v2, v3, [S

    fill-array-data v2, :array_32b

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 381
    new-array v2, v3, [S

    fill-array-data v2, :array_32c

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 382
    new-array v2, v3, [S

    fill-array-data v2, :array_32d

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 383
    new-array v2, v3, [S

    fill-array-data v2, :array_32e

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 384
    new-array v2, v3, [S

    fill-array-data v2, :array_32f

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 385
    new-array v2, v3, [S

    fill-array-data v2, :array_330

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 386
    new-array v2, v3, [S

    fill-array-data v2, :array_331

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 387
    new-array v2, v3, [S

    fill-array-data v2, :array_332

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v3, [S

    fill-array-data v2, :array_333

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v3, [S

    fill-array-data v2, :array_334

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v3, [S

    fill-array-data v2, :array_335

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 388
    new-array v2, v3, [S

    fill-array-data v2, :array_336

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v3, [S

    fill-array-data v2, :array_337

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v3, [S

    fill-array-data v2, :array_338

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v3, [S

    fill-array-data v2, :array_339

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 389
    new-array v2, v3, [S

    fill-array-data v2, :array_33a

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 390
    new-array v2, v3, [S

    fill-array-data v2, :array_33b

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 391
    new-array v2, v3, [S

    fill-array-data v2, :array_33c

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 392
    new-array v2, v3, [S

    fill-array-data v2, :array_33d

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 393
    new-array v2, v3, [S

    fill-array-data v2, :array_33e

    aput-object v2, v0, v1

    const/16 v1, 0x29

    .line 394
    new-array v2, v3, [S

    fill-array-data v2, :array_33f

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 395
    new-array v2, v3, [S

    fill-array-data v2, :array_340

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    .line 396
    new-array v2, v3, [S

    fill-array-data v2, :array_341

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 397
    new-array v2, v3, [S

    fill-array-data v2, :array_342

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 398
    new-array v2, v3, [S

    fill-array-data v2, :array_343

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 399
    new-array v2, v3, [S

    fill-array-data v2, :array_344

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v3, [S

    fill-array-data v2, :array_345

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 400
    new-array v2, v3, [S

    fill-array-data v2, :array_346

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v3, [S

    fill-array-data v2, :array_347

    aput-object v2, v0, v1

    const/16 v1, 0x32

    new-array v2, v3, [S

    fill-array-data v2, :array_348

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v3, [S

    fill-array-data v2, :array_349

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 401
    new-array v2, v3, [S

    fill-array-data v2, :array_34a

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v3, [S

    fill-array-data v2, :array_34b

    aput-object v2, v0, v1

    const/16 v1, 0x36

    new-array v2, v3, [S

    fill-array-data v2, :array_34c

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v3, [S

    fill-array-data v2, :array_34d

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 402
    new-array v2, v3, [S

    fill-array-data v2, :array_34e

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v3, [S

    fill-array-data v2, :array_34f

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    new-array v2, v3, [S

    fill-array-data v2, :array_350

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v3, [S

    fill-array-data v2, :array_351

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 403
    new-array v2, v3, [S

    fill-array-data v2, :array_352

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v3, [S

    fill-array-data v2, :array_353

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    new-array v2, v3, [S

    fill-array-data v2, :array_354

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    new-array v2, v3, [S

    fill-array-data v2, :array_355

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 404
    new-array v2, v3, [S

    fill-array-data v2, :array_356

    aput-object v2, v0, v1

    const/16 v1, 0x41

    new-array v2, v3, [S

    fill-array-data v2, :array_357

    aput-object v2, v0, v1

    const/16 v1, 0x42

    new-array v2, v3, [S

    fill-array-data v2, :array_358

    aput-object v2, v0, v1

    const/16 v1, 0x43

    new-array v2, v3, [S

    fill-array-data v2, :array_359

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 405
    new-array v2, v3, [S

    fill-array-data v2, :array_35a

    aput-object v2, v0, v1

    const/16 v1, 0x45

    new-array v2, v3, [S

    fill-array-data v2, :array_35b

    aput-object v2, v0, v1

    const/16 v1, 0x46

    new-array v2, v3, [S

    fill-array-data v2, :array_35c

    aput-object v2, v0, v1

    const/16 v1, 0x47

    new-array v2, v3, [S

    fill-array-data v2, :array_35d

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 406
    new-array v2, v3, [S

    fill-array-data v2, :array_35e

    aput-object v2, v0, v1

    const/16 v1, 0x49

    new-array v2, v3, [S

    fill-array-data v2, :array_35f

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    new-array v2, v3, [S

    fill-array-data v2, :array_360

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    new-array v2, v3, [S

    fill-array-data v2, :array_361

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 407
    new-array v2, v3, [S

    fill-array-data v2, :array_362

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    new-array v2, v3, [S

    fill-array-data v2, :array_363

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    new-array v2, v3, [S

    fill-array-data v2, :array_364

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    new-array v2, v3, [S

    fill-array-data v2, :array_365

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 408
    new-array v2, v3, [S

    fill-array-data v2, :array_366

    aput-object v2, v0, v1

    const/16 v1, 0x51

    new-array v2, v3, [S

    fill-array-data v2, :array_367

    aput-object v2, v0, v1

    const/16 v1, 0x52

    new-array v2, v3, [S

    fill-array-data v2, :array_368

    aput-object v2, v0, v1

    const/16 v1, 0x53

    new-array v2, v3, [S

    fill-array-data v2, :array_369

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 409
    new-array v2, v3, [S

    fill-array-data v2, :array_36a

    aput-object v2, v0, v1

    const/16 v1, 0x55

    new-array v2, v3, [S

    fill-array-data v2, :array_36b

    aput-object v2, v0, v1

    const/16 v1, 0x56

    new-array v2, v3, [S

    fill-array-data v2, :array_36c

    aput-object v2, v0, v1

    const/16 v1, 0x57

    new-array v2, v3, [S

    fill-array-data v2, :array_36d

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 410
    new-array v2, v3, [S

    fill-array-data v2, :array_36e

    aput-object v2, v0, v1

    const/16 v1, 0x59

    new-array v2, v3, [S

    fill-array-data v2, :array_36f

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    new-array v2, v3, [S

    fill-array-data v2, :array_370

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    new-array v2, v3, [S

    fill-array-data v2, :array_371

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 411
    new-array v2, v3, [S

    fill-array-data v2, :array_372

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    new-array v2, v3, [S

    fill-array-data v2, :array_373

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    new-array v2, v3, [S

    fill-array-data v2, :array_374

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    new-array v2, v3, [S

    fill-array-data v2, :array_375

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 412
    new-array v2, v3, [S

    fill-array-data v2, :array_376

    aput-object v2, v0, v1

    const/16 v1, 0x61

    new-array v2, v3, [S

    fill-array-data v2, :array_377

    aput-object v2, v0, v1

    const/16 v1, 0x62

    new-array v2, v3, [S

    fill-array-data v2, :array_378

    aput-object v2, v0, v1

    const/16 v1, 0x63

    new-array v2, v3, [S

    fill-array-data v2, :array_379

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 413
    new-array v2, v3, [S

    fill-array-data v2, :array_37a

    aput-object v2, v0, v1

    const/16 v1, 0x65

    new-array v2, v3, [S

    fill-array-data v2, :array_37b

    aput-object v2, v0, v1

    const/16 v1, 0x66

    new-array v2, v3, [S

    fill-array-data v2, :array_37c

    aput-object v2, v0, v1

    const/16 v1, 0x67

    new-array v2, v3, [S

    fill-array-data v2, :array_37d

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 414
    new-array v2, v3, [S

    fill-array-data v2, :array_37e

    aput-object v2, v0, v1

    const/16 v1, 0x69

    new-array v2, v3, [S

    fill-array-data v2, :array_37f

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    new-array v2, v3, [S

    fill-array-data v2, :array_380

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    new-array v2, v3, [S

    fill-array-data v2, :array_381

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 415
    new-array v2, v3, [S

    fill-array-data v2, :array_382

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    new-array v2, v3, [S

    fill-array-data v2, :array_383

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    new-array v2, v3, [S

    fill-array-data v2, :array_384

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    new-array v2, v3, [S

    fill-array-data v2, :array_385

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 416
    new-array v2, v3, [S

    fill-array-data v2, :array_386

    aput-object v2, v0, v1

    const/16 v1, 0x71

    new-array v2, v3, [S

    fill-array-data v2, :array_387

    aput-object v2, v0, v1

    const/16 v1, 0x72

    new-array v2, v3, [S

    fill-array-data v2, :array_388

    aput-object v2, v0, v1

    const/16 v1, 0x73

    new-array v2, v3, [S

    fill-array-data v2, :array_389

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 417
    new-array v2, v3, [S

    fill-array-data v2, :array_38a

    aput-object v2, v0, v1

    const/16 v1, 0x75

    new-array v2, v3, [S

    fill-array-data v2, :array_38b

    aput-object v2, v0, v1

    const/16 v1, 0x76

    new-array v2, v3, [S

    fill-array-data v2, :array_38c

    aput-object v2, v0, v1

    const/16 v1, 0x77

    new-array v2, v3, [S

    fill-array-data v2, :array_38d

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 418
    new-array v2, v3, [S

    fill-array-data v2, :array_38e

    aput-object v2, v0, v1

    const/16 v1, 0x79

    new-array v2, v3, [S

    fill-array-data v2, :array_38f

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    new-array v2, v3, [S

    fill-array-data v2, :array_390

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    new-array v2, v3, [S

    fill-array-data v2, :array_391

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 419
    new-array v2, v3, [S

    fill-array-data v2, :array_392

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    new-array v2, v3, [S

    fill-array-data v2, :array_393

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    new-array v2, v3, [S

    fill-array-data v2, :array_394

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    new-array v2, v3, [S

    fill-array-data v2, :array_395

    aput-object v2, v0, v1

    const/16 v1, 0x80

    .line 420
    new-array v2, v3, [S

    fill-array-data v2, :array_396

    aput-object v2, v0, v1

    const/16 v1, 0x81

    new-array v2, v3, [S

    fill-array-data v2, :array_397

    aput-object v2, v0, v1

    const/16 v1, 0x82

    new-array v2, v3, [S

    fill-array-data v2, :array_398

    aput-object v2, v0, v1

    const/16 v1, 0x83

    new-array v2, v3, [S

    fill-array-data v2, :array_399

    aput-object v2, v0, v1

    const/16 v1, 0x84

    .line 421
    new-array v2, v3, [S

    fill-array-data v2, :array_39a

    aput-object v2, v0, v1

    const/16 v1, 0x85

    new-array v2, v3, [S

    fill-array-data v2, :array_39b

    aput-object v2, v0, v1

    const/16 v1, 0x86

    new-array v2, v3, [S

    fill-array-data v2, :array_39c

    aput-object v2, v0, v1

    const/16 v1, 0x87

    new-array v2, v3, [S

    fill-array-data v2, :array_39d

    aput-object v2, v0, v1

    const/16 v1, 0x88

    .line 422
    new-array v2, v3, [S

    fill-array-data v2, :array_39e

    aput-object v2, v0, v1

    const/16 v1, 0x89

    .line 423
    new-array v2, v3, [S

    fill-array-data v2, :array_39f

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    .line 424
    new-array v2, v3, [S

    fill-array-data v2, :array_3a0

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    .line 425
    new-array v2, v3, [S

    fill-array-data v2, :array_3a1

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    .line 426
    new-array v2, v3, [S

    fill-array-data v2, :array_3a2

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    .line 427
    new-array v2, v3, [S

    fill-array-data v2, :array_3a3

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    .line 428
    new-array v2, v3, [S

    fill-array-data v2, :array_3a4

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    new-array v2, v3, [S

    fill-array-data v2, :array_3a5

    aput-object v2, v0, v1

    const/16 v1, 0x90

    .line 429
    new-array v2, v3, [S

    fill-array-data v2, :array_3a6

    aput-object v2, v0, v1

    const/16 v1, 0x91

    new-array v2, v3, [S

    fill-array-data v2, :array_3a7

    aput-object v2, v0, v1

    const/16 v1, 0x92

    .line 430
    new-array v2, v3, [S

    fill-array-data v2, :array_3a8

    aput-object v2, v0, v1

    const/16 v1, 0x93

    .line 431
    new-array v2, v3, [S

    fill-array-data v2, :array_3a9

    aput-object v2, v0, v1

    const/16 v1, 0x94

    .line 432
    new-array v2, v3, [S

    fill-array-data v2, :array_3aa

    aput-object v2, v0, v1

    const/16 v1, 0x95

    .line 433
    new-array v2, v3, [S

    fill-array-data v2, :array_3ab

    aput-object v2, v0, v1

    const/16 v1, 0x96

    .line 434
    new-array v2, v3, [S

    fill-array-data v2, :array_3ac

    aput-object v2, v0, v1

    const/16 v1, 0x97

    .line 435
    new-array v2, v3, [S

    fill-array-data v2, :array_3ad

    aput-object v2, v0, v1

    const/16 v1, 0x98

    .line 436
    new-array v2, v3, [S

    fill-array-data v2, :array_3ae

    aput-object v2, v0, v1

    const/16 v1, 0x99

    new-array v2, v3, [S

    fill-array-data v2, :array_3af

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    .line 437
    new-array v2, v3, [S

    fill-array-data v2, :array_3b0

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    .line 438
    new-array v2, v3, [S

    fill-array-data v2, :array_3b1

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    .line 439
    new-array v2, v3, [S

    aput-short v6, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    new-array v2, v3, [S

    aput-short v6, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    new-array v2, v3, [S

    aput-short v6, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    new-array v2, v3, [S

    aput-short v6, v2, v4

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    .line 440
    new-array v2, v3, [S

    fill-array-data v2, :array_3b2

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    new-array v2, v3, [S

    fill-array-data v2, :array_3b3

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    new-array v2, v3, [S

    fill-array-data v2, :array_3b4

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    new-array v2, v3, [S

    fill-array-data v2, :array_3b5

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    .line 441
    new-array v2, v3, [S

    fill-array-data v2, :array_3b6

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    new-array v2, v3, [S

    fill-array-data v2, :array_3b7

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    new-array v2, v3, [S

    fill-array-data v2, :array_3b8

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    new-array v2, v3, [S

    fill-array-data v2, :array_3b9

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    .line 442
    new-array v2, v3, [S

    fill-array-data v2, :array_3ba

    aput-object v2, v0, v1

    const/16 v1, 0xa9

    new-array v2, v3, [S

    fill-array-data v2, :array_3bb

    aput-object v2, v0, v1

    const/16 v1, 0xaa

    new-array v2, v3, [S

    fill-array-data v2, :array_3bc

    aput-object v2, v0, v1

    const/16 v1, 0xab

    new-array v2, v3, [S

    fill-array-data v2, :array_3bd

    aput-object v2, v0, v1

    const/16 v1, 0xac

    .line 443
    new-array v2, v3, [S

    fill-array-data v2, :array_3be

    aput-object v2, v0, v1

    const/16 v1, 0xad

    new-array v2, v3, [S

    fill-array-data v2, :array_3bf

    aput-object v2, v0, v1

    const/16 v1, 0xae

    new-array v2, v3, [S

    fill-array-data v2, :array_3c0

    aput-object v2, v0, v1

    const/16 v1, 0xaf

    new-array v2, v3, [S

    fill-array-data v2, :array_3c1

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    .line 444
    new-array v2, v3, [S

    fill-array-data v2, :array_3c2

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    new-array v2, v3, [S

    fill-array-data v2, :array_3c3

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    new-array v2, v3, [S

    fill-array-data v2, :array_3c4

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    new-array v2, v3, [S

    fill-array-data v2, :array_3c5

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    .line 445
    new-array v2, v3, [S

    fill-array-data v2, :array_3c6

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    new-array v2, v3, [S

    fill-array-data v2, :array_3c7

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    new-array v2, v3, [S

    fill-array-data v2, :array_3c8

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    new-array v2, v3, [S

    fill-array-data v2, :array_3c9

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    .line 446
    new-array v2, v3, [S

    fill-array-data v2, :array_3ca

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    new-array v2, v3, [S

    fill-array-data v2, :array_3cb

    aput-object v2, v0, v1

    const/16 v1, 0xba

    new-array v2, v3, [S

    fill-array-data v2, :array_3cc

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    new-array v2, v3, [S

    fill-array-data v2, :array_3cd

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    .line 447
    new-array v2, v3, [S

    fill-array-data v2, :array_3ce

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    new-array v2, v3, [S

    fill-array-data v2, :array_3cf

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    new-array v2, v3, [S

    fill-array-data v2, :array_3d0

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    new-array v2, v3, [S

    fill-array-data v2, :array_3d1

    aput-object v2, v0, v1

    .line 371
    sput-object v0, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab2:[[S

    .line 450
    const/16 v0, 0x40

    new-array v0, v0, [[S

    .line 451
    new-array v1, v3, [S

    fill-array-data v1, :array_3d2

    aput-object v1, v0, v4

    const/4 v1, 0x1

    new-array v2, v3, [S

    fill-array-data v2, :array_3d3

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_3d4

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [S

    fill-array-data v2, :array_3d5

    aput-object v2, v0, v1

    .line 452
    new-array v1, v3, [S

    fill-array-data v1, :array_3d6

    aput-object v1, v0, v5

    const/4 v1, 0x5

    .line 453
    new-array v2, v3, [S

    fill-array-data v2, :array_3d7

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 454
    new-array v2, v3, [S

    fill-array-data v2, :array_3d8

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [S

    fill-array-data v2, :array_3d9

    aput-object v2, v0, v1

    .line 455
    new-array v1, v3, [S

    fill-array-data v1, :array_3da

    aput-object v1, v0, v7

    const/16 v1, 0x9

    new-array v2, v3, [S

    fill-array-data v2, :array_3db

    aput-object v2, v0, v1

    new-array v1, v3, [S

    fill-array-data v1, :array_3dc

    aput-object v1, v0, v6

    const/16 v1, 0xb

    new-array v2, v3, [S

    fill-array-data v2, :array_3dd

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 456
    new-array v2, v3, [S

    fill-array-data v2, :array_3de

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [S

    fill-array-data v2, :array_3df

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v3, [S

    fill-array-data v2, :array_3e0

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [S

    fill-array-data v2, :array_3e1

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 457
    new-array v2, v3, [S

    fill-array-data v2, :array_3e2

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [S

    fill-array-data v2, :array_3e3

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v3, [S

    fill-array-data v2, :array_3e4

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v3, [S

    fill-array-data v2, :array_3e5

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 458
    new-array v2, v3, [S

    fill-array-data v2, :array_3e6

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v3, [S

    fill-array-data v2, :array_3e7

    aput-object v2, v0, v1

    const/16 v1, 0x16

    new-array v2, v3, [S

    fill-array-data v2, :array_3e8

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v3, [S

    fill-array-data v2, :array_3e9

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 459
    new-array v2, v3, [S

    fill-array-data v2, :array_3ea

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v3, [S

    fill-array-data v2, :array_3eb

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v3, [S

    fill-array-data v2, :array_3ec

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v3, [S

    fill-array-data v2, :array_3ed

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 460
    new-array v2, v3, [S

    fill-array-data v2, :array_3ee

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v3, [S

    fill-array-data v2, :array_3ef

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v3, [S

    fill-array-data v2, :array_3f0

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v3, [S

    fill-array-data v2, :array_3f1

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 461
    new-array v2, v3, [S

    fill-array-data v2, :array_3f2

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v3, [S

    fill-array-data v2, :array_3f3

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v3, [S

    fill-array-data v2, :array_3f4

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v3, [S

    fill-array-data v2, :array_3f5

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 462
    new-array v2, v3, [S

    fill-array-data v2, :array_3f6

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v3, [S

    fill-array-data v2, :array_3f7

    aput-object v2, v0, v1

    const/16 v1, 0x26

    new-array v2, v3, [S

    fill-array-data v2, :array_3f8

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v3, [S

    fill-array-data v2, :array_3f9

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 463
    new-array v2, v3, [S

    fill-array-data v2, :array_3fa

    aput-object v2, v0, v1

    const/16 v1, 0x29

    new-array v2, v3, [S

    fill-array-data v2, :array_3fb

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    new-array v2, v3, [S

    fill-array-data v2, :array_3fc

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    new-array v2, v3, [S

    fill-array-data v2, :array_3fd

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 464
    new-array v2, v3, [S

    fill-array-data v2, :array_3fe

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    new-array v2, v3, [S

    fill-array-data v2, :array_3ff

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    new-array v2, v3, [S

    fill-array-data v2, :array_400

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    new-array v2, v3, [S

    fill-array-data v2, :array_401

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 465
    new-array v2, v3, [S

    fill-array-data v2, :array_402

    aput-object v2, v0, v1

    const/16 v1, 0x31

    new-array v2, v3, [S

    fill-array-data v2, :array_403

    aput-object v2, v0, v1

    const/16 v1, 0x32

    new-array v2, v3, [S

    fill-array-data v2, :array_404

    aput-object v2, v0, v1

    const/16 v1, 0x33

    new-array v2, v3, [S

    fill-array-data v2, :array_405

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 466
    new-array v2, v3, [S

    fill-array-data v2, :array_406

    aput-object v2, v0, v1

    const/16 v1, 0x35

    new-array v2, v3, [S

    fill-array-data v2, :array_407

    aput-object v2, v0, v1

    const/16 v1, 0x36

    new-array v2, v3, [S

    fill-array-data v2, :array_408

    aput-object v2, v0, v1

    const/16 v1, 0x37

    new-array v2, v3, [S

    fill-array-data v2, :array_409

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 467
    new-array v2, v3, [S

    fill-array-data v2, :array_40a

    aput-object v2, v0, v1

    const/16 v1, 0x39

    new-array v2, v3, [S

    fill-array-data v2, :array_40b

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    new-array v2, v3, [S

    fill-array-data v2, :array_40c

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    new-array v2, v3, [S

    fill-array-data v2, :array_40d

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 468
    new-array v2, v3, [S

    fill-array-data v2, :array_40e

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    new-array v2, v3, [S

    fill-array-data v2, :array_40f

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    new-array v2, v3, [S

    fill-array-data v2, :array_410

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    new-array v2, v3, [S

    fill-array-data v2, :array_411

    aput-object v2, v0, v1

    .line 450
    sput-object v0, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab3:[[S

    .line 469
    return-void

    .line 49
    :array_0
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_1
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 50
    :array_2
    .array-data 2
        0x7s
        0x8s
    .end array-data

    .line 51
    :array_3
    .array-data 2
        0x7s
        0x7s
    .end array-data

    .line 52
    :array_4
    .array-data 2
        0x6s
        0x6s
    .end array-data

    :array_5
    .array-data 2
        0x6s
        0x6s
    .end array-data

    .line 53
    :array_6
    .array-data 2
        0x6s
        0x5s
    .end array-data

    :array_7
    .array-data 2
        0x6s
        0x5s
    .end array-data

    .line 58
    :array_8
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_9
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 59
    :array_a
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_b
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 60
    :array_c
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_d
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 61
    :array_e
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_f
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 62
    :array_10
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_11
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 63
    :array_12
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_13
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 64
    :array_14
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_15
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 65
    :array_16
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_17
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 66
    :array_18
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_19
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 67
    :array_1a
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_1b
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 68
    :array_1c
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_1d
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 69
    :array_1e
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_1f
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 70
    :array_20
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_21
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 71
    :array_22
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_23
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 72
    :array_24
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_25
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 73
    :array_26
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_27
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 74
    :array_28
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_29
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 75
    :array_2a
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_2b
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 76
    :array_2c
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_2d
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 77
    :array_2e
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_2f
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 78
    :array_30
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_31
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 79
    :array_32
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_33
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 80
    :array_34
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_35
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 81
    :array_36
    .array-data 2
        0x3s
        0x3s
    .end array-data

    :array_37
    .array-data 2
        0x3s
        0x3s
    .end array-data

    .line 82
    :array_38
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_39
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 83
    :array_3a
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_3b
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 84
    :array_3c
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_3d
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 85
    :array_3e
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_3f
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 86
    :array_40
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_41
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 87
    :array_42
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_43
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 88
    :array_44
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_45
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 89
    :array_46
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_47
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 90
    :array_48
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_49
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 91
    :array_4a
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_4b
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 92
    :array_4c
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_4d
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 93
    :array_4e
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_4f
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 94
    :array_50
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_51
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 95
    :array_52
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_53
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 96
    :array_54
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_55
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 97
    :array_56
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_57
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 98
    :array_58
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_59
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 99
    :array_5a
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_5b
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 100
    :array_5c
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_5d
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 101
    :array_5e
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_5f
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 102
    :array_60
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_61
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 103
    :array_62
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_63
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 104
    :array_64
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_65
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 105
    :array_66
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_67
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 106
    :array_68
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_69
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 107
    :array_6a
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_6b
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 108
    :array_6c
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_6d
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 109
    :array_6e
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_6f
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 110
    :array_70
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_71
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 111
    :array_72
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_73
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 112
    :array_74
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_75
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 113
    :array_76
    .array-data 2
        0x1s
        0x2s
    .end array-data

    :array_77
    .array-data 2
        0x1s
        0x2s
    .end array-data

    .line 121
    :array_78
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 122
    :array_79
    .array-data 2
        0xcs
        -0x2s
    .end array-data

    .line 123
    :array_7a
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_7b
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 124
    :array_7c
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_7d
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_7e
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_7f
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 125
    :array_80
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_81
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_82
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_83
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 126
    :array_84
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_85
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_86
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_87
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 127
    :array_88
    .array-data 2
        0xbs
        0x700s
    .end array-data

    :array_89
    .array-data 2
        0xbs
        0x700s
    .end array-data

    .line 128
    :array_8a
    .array-data 2
        0xcs
        0x7c0s
    .end array-data

    .line 129
    :array_8b
    .array-data 2
        0xcs
        0x800s
    .end array-data

    .line 130
    :array_8c
    .array-data 2
        0xcs
        0x840s
    .end array-data

    .line 131
    :array_8d
    .array-data 2
        0xcs
        0x880s
    .end array-data

    .line 132
    :array_8e
    .array-data 2
        0xcs
        0x8c0s
    .end array-data

    .line 133
    :array_8f
    .array-data 2
        0xcs
        0x900s
    .end array-data

    .line 134
    :array_90
    .array-data 2
        0xbs
        0x740s
    .end array-data

    :array_91
    .array-data 2
        0xbs
        0x740s
    .end array-data

    .line 135
    :array_92
    .array-data 2
        0xbs
        0x780s
    .end array-data

    :array_93
    .array-data 2
        0xbs
        0x780s
    .end array-data

    .line 136
    :array_94
    .array-data 2
        0xcs
        0x940s
    .end array-data

    .line 137
    :array_95
    .array-data 2
        0xcs
        0x980s
    .end array-data

    .line 138
    :array_96
    .array-data 2
        0xcs
        0x9c0s
    .end array-data

    .line 139
    :array_97
    .array-data 2
        0xcs
        0xa00s
    .end array-data

    .line 143
    :array_98
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_99
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_9a
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_9b
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 144
    :array_9c
    .array-data 2
        0x8s
        0x1ds
    .end array-data

    :array_9d
    .array-data 2
        0x8s
        0x1ds
    .end array-data

    .line 145
    :array_9e
    .array-data 2
        0x8s
        0x1es
    .end array-data

    :array_9f
    .array-data 2
        0x8s
        0x1es
    .end array-data

    .line 146
    :array_a0
    .array-data 2
        0x8s
        0x2ds
    .end array-data

    :array_a1
    .array-data 2
        0x8s
        0x2ds
    .end array-data

    .line 147
    :array_a2
    .array-data 2
        0x8s
        0x2es
    .end array-data

    :array_a3
    .array-data 2
        0x8s
        0x2es
    .end array-data

    .line 148
    :array_a4
    .array-data 2
        0x7s
        0x16s
    .end array-data

    :array_a5
    .array-data 2
        0x7s
        0x16s
    .end array-data

    :array_a6
    .array-data 2
        0x7s
        0x16s
    .end array-data

    :array_a7
    .array-data 2
        0x7s
        0x16s
    .end array-data

    .line 149
    :array_a8
    .array-data 2
        0x7s
        0x17s
    .end array-data

    :array_a9
    .array-data 2
        0x7s
        0x17s
    .end array-data

    :array_aa
    .array-data 2
        0x7s
        0x17s
    .end array-data

    :array_ab
    .array-data 2
        0x7s
        0x17s
    .end array-data

    .line 150
    :array_ac
    .array-data 2
        0x8s
        0x2fs
    .end array-data

    :array_ad
    .array-data 2
        0x8s
        0x2fs
    .end array-data

    .line 151
    :array_ae
    .array-data 2
        0x8s
        0x30s
    .end array-data

    :array_af
    .array-data 2
        0x8s
        0x30s
    .end array-data

    .line 152
    :array_b0
    .array-data 2
        0x6s
        0xds
    .end array-data

    :array_b1
    .array-data 2
        0x6s
        0xds
    .end array-data

    :array_b2
    .array-data 2
        0x6s
        0xds
    .end array-data

    :array_b3
    .array-data 2
        0x6s
        0xds
    .end array-data

    .line 153
    :array_b4
    .array-data 2
        0x6s
        0xds
    .end array-data

    :array_b5
    .array-data 2
        0x6s
        0xds
    .end array-data

    :array_b6
    .array-data 2
        0x6s
        0xds
    .end array-data

    :array_b7
    .array-data 2
        0x6s
        0xds
    .end array-data

    .line 154
    :array_b8
    .array-data 2
        0x7s
        0x14s
    .end array-data

    :array_b9
    .array-data 2
        0x7s
        0x14s
    .end array-data

    :array_ba
    .array-data 2
        0x7s
        0x14s
    .end array-data

    :array_bb
    .array-data 2
        0x7s
        0x14s
    .end array-data

    .line 155
    :array_bc
    .array-data 2
        0x8s
        0x21s
    .end array-data

    :array_bd
    .array-data 2
        0x8s
        0x21s
    .end array-data

    .line 156
    :array_be
    .array-data 2
        0x8s
        0x22s
    .end array-data

    :array_bf
    .array-data 2
        0x8s
        0x22s
    .end array-data

    .line 157
    :array_c0
    .array-data 2
        0x8s
        0x23s
    .end array-data

    :array_c1
    .array-data 2
        0x8s
        0x23s
    .end array-data

    .line 158
    :array_c2
    .array-data 2
        0x8s
        0x24s
    .end array-data

    :array_c3
    .array-data 2
        0x8s
        0x24s
    .end array-data

    .line 159
    :array_c4
    .array-data 2
        0x8s
        0x25s
    .end array-data

    :array_c5
    .array-data 2
        0x8s
        0x25s
    .end array-data

    .line 160
    :array_c6
    .array-data 2
        0x8s
        0x26s
    .end array-data

    :array_c7
    .array-data 2
        0x8s
        0x26s
    .end array-data

    .line 161
    :array_c8
    .array-data 2
        0x7s
        0x13s
    .end array-data

    :array_c9
    .array-data 2
        0x7s
        0x13s
    .end array-data

    :array_ca
    .array-data 2
        0x7s
        0x13s
    .end array-data

    :array_cb
    .array-data 2
        0x7s
        0x13s
    .end array-data

    .line 162
    :array_cc
    .array-data 2
        0x8s
        0x1fs
    .end array-data

    :array_cd
    .array-data 2
        0x8s
        0x1fs
    .end array-data

    .line 163
    :array_ce
    .array-data 2
        0x8s
        0x20s
    .end array-data

    :array_cf
    .array-data 2
        0x8s
        0x20s
    .end array-data

    .line 164
    :array_d0
    .array-data 2
        0x6s
        0x1s
    .end array-data

    :array_d1
    .array-data 2
        0x6s
        0x1s
    .end array-data

    :array_d2
    .array-data 2
        0x6s
        0x1s
    .end array-data

    :array_d3
    .array-data 2
        0x6s
        0x1s
    .end array-data

    .line 165
    :array_d4
    .array-data 2
        0x6s
        0x1s
    .end array-data

    :array_d5
    .array-data 2
        0x6s
        0x1s
    .end array-data

    :array_d6
    .array-data 2
        0x6s
        0x1s
    .end array-data

    :array_d7
    .array-data 2
        0x6s
        0x1s
    .end array-data

    .line 166
    :array_d8
    .array-data 2
        0x6s
        0xcs
    .end array-data

    :array_d9
    .array-data 2
        0x6s
        0xcs
    .end array-data

    :array_da
    .array-data 2
        0x6s
        0xcs
    .end array-data

    :array_db
    .array-data 2
        0x6s
        0xcs
    .end array-data

    .line 167
    :array_dc
    .array-data 2
        0x6s
        0xcs
    .end array-data

    :array_dd
    .array-data 2
        0x6s
        0xcs
    .end array-data

    :array_de
    .array-data 2
        0x6s
        0xcs
    .end array-data

    :array_df
    .array-data 2
        0x6s
        0xcs
    .end array-data

    .line 168
    :array_e0
    .array-data 2
        0x8s
        0x35s
    .end array-data

    :array_e1
    .array-data 2
        0x8s
        0x35s
    .end array-data

    .line 169
    :array_e2
    .array-data 2
        0x8s
        0x36s
    .end array-data

    :array_e3
    .array-data 2
        0x8s
        0x36s
    .end array-data

    .line 170
    :array_e4
    .array-data 2
        0x7s
        0x1as
    .end array-data

    :array_e5
    .array-data 2
        0x7s
        0x1as
    .end array-data

    :array_e6
    .array-data 2
        0x7s
        0x1as
    .end array-data

    :array_e7
    .array-data 2
        0x7s
        0x1as
    .end array-data

    .line 171
    :array_e8
    .array-data 2
        0x8s
        0x27s
    .end array-data

    :array_e9
    .array-data 2
        0x8s
        0x27s
    .end array-data

    .line 172
    :array_ea
    .array-data 2
        0x8s
        0x28s
    .end array-data

    :array_eb
    .array-data 2
        0x8s
        0x28s
    .end array-data

    .line 173
    :array_ec
    .array-data 2
        0x8s
        0x29s
    .end array-data

    :array_ed
    .array-data 2
        0x8s
        0x29s
    .end array-data

    .line 174
    :array_ee
    .array-data 2
        0x8s
        0x2as
    .end array-data

    :array_ef
    .array-data 2
        0x8s
        0x2as
    .end array-data

    .line 175
    :array_f0
    .array-data 2
        0x8s
        0x2bs
    .end array-data

    :array_f1
    .array-data 2
        0x8s
        0x2bs
    .end array-data

    .line 176
    :array_f2
    .array-data 2
        0x8s
        0x2cs
    .end array-data

    :array_f3
    .array-data 2
        0x8s
        0x2cs
    .end array-data

    .line 177
    :array_f4
    .array-data 2
        0x7s
        0x15s
    .end array-data

    :array_f5
    .array-data 2
        0x7s
        0x15s
    .end array-data

    :array_f6
    .array-data 2
        0x7s
        0x15s
    .end array-data

    :array_f7
    .array-data 2
        0x7s
        0x15s
    .end array-data

    .line 178
    :array_f8
    .array-data 2
        0x7s
        0x1cs
    .end array-data

    :array_f9
    .array-data 2
        0x7s
        0x1cs
    .end array-data

    :array_fa
    .array-data 2
        0x7s
        0x1cs
    .end array-data

    :array_fb
    .array-data 2
        0x7s
        0x1cs
    .end array-data

    .line 179
    :array_fc
    .array-data 2
        0x8s
        0x3ds
    .end array-data

    :array_fd
    .array-data 2
        0x8s
        0x3ds
    .end array-data

    .line 180
    :array_fe
    .array-data 2
        0x8s
        0x3es
    .end array-data

    :array_ff
    .array-data 2
        0x8s
        0x3es
    .end array-data

    .line 181
    :array_100
    .array-data 2
        0x8s
        0x3fs
    .end array-data

    :array_101
    .array-data 2
        0x8s
        0x3fs
    .end array-data

    .line 183
    :array_102
    .array-data 2
        0x8s
        0x140s
    .end array-data

    :array_103
    .array-data 2
        0x8s
        0x140s
    .end array-data

    .line 184
    :array_104
    .array-data 2
        0x8s
        0x180s
    .end array-data

    :array_105
    .array-data 2
        0x8s
        0x180s
    .end array-data

    .line 185
    :array_106
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_107
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_108
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_109
    .array-data 2
        0x5s
        0xas
    .end array-data

    .line 186
    :array_10a
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_10b
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_10c
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_10d
    .array-data 2
        0x5s
        0xas
    .end array-data

    .line 187
    :array_10e
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_10f
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_110
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_111
    .array-data 2
        0x5s
        0xas
    .end array-data

    .line 188
    :array_112
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_113
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_114
    .array-data 2
        0x5s
        0xas
    .end array-data

    :array_115
    .array-data 2
        0x5s
        0xas
    .end array-data

    .line 189
    :array_116
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_117
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_118
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_119
    .array-data 2
        0x5s
        0xbs
    .end array-data

    .line 190
    :array_11a
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_11b
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_11c
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_11d
    .array-data 2
        0x5s
        0xbs
    .end array-data

    .line 191
    :array_11e
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_11f
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_120
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_121
    .array-data 2
        0x5s
        0xbs
    .end array-data

    .line 192
    :array_122
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_123
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_124
    .array-data 2
        0x5s
        0xbs
    .end array-data

    :array_125
    .array-data 2
        0x5s
        0xbs
    .end array-data

    .line 193
    :array_126
    .array-data 2
        0x7s
        0x1bs
    .end array-data

    :array_127
    .array-data 2
        0x7s
        0x1bs
    .end array-data

    :array_128
    .array-data 2
        0x7s
        0x1bs
    .end array-data

    :array_129
    .array-data 2
        0x7s
        0x1bs
    .end array-data

    .line 194
    :array_12a
    .array-data 2
        0x8s
        0x3bs
    .end array-data

    :array_12b
    .array-data 2
        0x8s
        0x3bs
    .end array-data

    .line 195
    :array_12c
    .array-data 2
        0x8s
        0x3cs
    .end array-data

    :array_12d
    .array-data 2
        0x8s
        0x3cs
    .end array-data

    .line 196
    :array_12e
    .array-data 2
        0x9s
        0x5c0s
    .end array-data

    .line 197
    :array_12f
    .array-data 2
        0x9s
        0x600s
    .end array-data

    .line 198
    :array_130
    .array-data 2
        0x9s
        0x640s
    .end array-data

    .line 199
    :array_131
    .array-data 2
        0x9s
        0x6c0s
    .end array-data

    .line 200
    :array_132
    .array-data 2
        0x7s
        0x12s
    .end array-data

    :array_133
    .array-data 2
        0x7s
        0x12s
    .end array-data

    :array_134
    .array-data 2
        0x7s
        0x12s
    .end array-data

    :array_135
    .array-data 2
        0x7s
        0x12s
    .end array-data

    .line 201
    :array_136
    .array-data 2
        0x7s
        0x18s
    .end array-data

    :array_137
    .array-data 2
        0x7s
        0x18s
    .end array-data

    :array_138
    .array-data 2
        0x7s
        0x18s
    .end array-data

    :array_139
    .array-data 2
        0x7s
        0x18s
    .end array-data

    .line 202
    :array_13a
    .array-data 2
        0x8s
        0x31s
    .end array-data

    :array_13b
    .array-data 2
        0x8s
        0x31s
    .end array-data

    .line 203
    :array_13c
    .array-data 2
        0x8s
        0x32s
    .end array-data

    :array_13d
    .array-data 2
        0x8s
        0x32s
    .end array-data

    .line 204
    :array_13e
    .array-data 2
        0x8s
        0x33s
    .end array-data

    :array_13f
    .array-data 2
        0x8s
        0x33s
    .end array-data

    .line 205
    :array_140
    .array-data 2
        0x8s
        0x34s
    .end array-data

    :array_141
    .array-data 2
        0x8s
        0x34s
    .end array-data

    .line 206
    :array_142
    .array-data 2
        0x7s
        0x19s
    .end array-data

    :array_143
    .array-data 2
        0x7s
        0x19s
    .end array-data

    :array_144
    .array-data 2
        0x7s
        0x19s
    .end array-data

    :array_145
    .array-data 2
        0x7s
        0x19s
    .end array-data

    .line 207
    :array_146
    .array-data 2
        0x8s
        0x37s
    .end array-data

    :array_147
    .array-data 2
        0x8s
        0x37s
    .end array-data

    .line 208
    :array_148
    .array-data 2
        0x8s
        0x38s
    .end array-data

    :array_149
    .array-data 2
        0x8s
        0x38s
    .end array-data

    .line 209
    :array_14a
    .array-data 2
        0x8s
        0x39s
    .end array-data

    :array_14b
    .array-data 2
        0x8s
        0x39s
    .end array-data

    .line 210
    :array_14c
    .array-data 2
        0x8s
        0x3as
    .end array-data

    :array_14d
    .array-data 2
        0x8s
        0x3as
    .end array-data

    .line 211
    :array_14e
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    :array_14f
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    :array_150
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    :array_151
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    .line 212
    :array_152
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    :array_153
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    :array_154
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    :array_155
    .array-data 2
        0x6s
        0xc0s
    .end array-data

    .line 213
    :array_156
    .array-data 2
        0x6s
        0x680s
    .end array-data

    :array_157
    .array-data 2
        0x6s
        0x680s
    .end array-data

    :array_158
    .array-data 2
        0x6s
        0x680s
    .end array-data

    :array_159
    .array-data 2
        0x6s
        0x680s
    .end array-data

    .line 214
    :array_15a
    .array-data 2
        0x6s
        0x680s
    .end array-data

    :array_15b
    .array-data 2
        0x6s
        0x680s
    .end array-data

    :array_15c
    .array-data 2
        0x6s
        0x680s
    .end array-data

    :array_15d
    .array-data 2
        0x6s
        0x680s
    .end array-data

    .line 215
    :array_15e
    .array-data 2
        0x8s
        0x1c0s
    .end array-data

    :array_15f
    .array-data 2
        0x8s
        0x1c0s
    .end array-data

    .line 216
    :array_160
    .array-data 2
        0x8s
        0x200s
    .end array-data

    :array_161
    .array-data 2
        0x8s
        0x200s
    .end array-data

    .line 217
    :array_162
    .array-data 2
        0x9s
        0x2c0s
    .end array-data

    .line 218
    :array_163
    .array-data 2
        0x9s
        0x300s
    .end array-data

    .line 219
    :array_164
    .array-data 2
        0x8s
        0x280s
    .end array-data

    :array_165
    .array-data 2
        0x8s
        0x280s
    .end array-data

    .line 220
    :array_166
    .array-data 2
        0x8s
        0x240s
    .end array-data

    :array_167
    .array-data 2
        0x8s
        0x240s
    .end array-data

    .line 221
    :array_168
    .array-data 2
        0x9s
        0x340s
    .end array-data

    .line 222
    :array_169
    .array-data 2
        0x9s
        0x380s
    .end array-data

    .line 223
    :array_16a
    .array-data 2
        0x9s
        0x3c0s
    .end array-data

    .line 224
    :array_16b
    .array-data 2
        0x9s
        0x400s
    .end array-data

    .line 225
    :array_16c
    .array-data 2
        0x9s
        0x440s
    .end array-data

    .line 226
    :array_16d
    .array-data 2
        0x9s
        0x480s
    .end array-data

    .line 227
    :array_16e
    .array-data 2
        0x9s
        0x4c0s
    .end array-data

    .line 228
    :array_16f
    .array-data 2
        0x9s
        0x500s
    .end array-data

    .line 229
    :array_170
    .array-data 2
        0x9s
        0x540s
    .end array-data

    .line 230
    :array_171
    .array-data 2
        0x9s
        0x580s
    .end array-data

    .line 231
    :array_172
    .array-data 2
        0x7s
        0x100s
    .end array-data

    :array_173
    .array-data 2
        0x7s
        0x100s
    .end array-data

    :array_174
    .array-data 2
        0x7s
        0x100s
    .end array-data

    :array_175
    .array-data 2
        0x7s
        0x100s
    .end array-data

    .line 232
    :array_176
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_177
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_178
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_179
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 233
    :array_17a
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_17b
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_17c
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_17d
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 234
    :array_17e
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_17f
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_180
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_181
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 235
    :array_182
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_183
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_184
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_185
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 236
    :array_186
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_187
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_188
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_189
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 237
    :array_18a
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_18b
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_18c
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_18d
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 238
    :array_18e
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_18f
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_190
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_191
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 239
    :array_192
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_193
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_194
    .array-data 2
        0x4s
        0x2s
    .end array-data

    :array_195
    .array-data 2
        0x4s
        0x2s
    .end array-data

    .line 240
    :array_196
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_197
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_198
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_199
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 241
    :array_19a
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_19b
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_19c
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_19d
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 242
    :array_19e
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_19f
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a0
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a1
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 243
    :array_1a2
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a3
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a4
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a5
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 244
    :array_1a6
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a7
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a8
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1a9
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 245
    :array_1aa
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1ab
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1ac
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1ad
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 246
    :array_1ae
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1af
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1b0
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1b1
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 247
    :array_1b2
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1b3
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1b4
    .array-data 2
        0x4s
        0x3s
    .end array-data

    :array_1b5
    .array-data 2
        0x4s
        0x3s
    .end array-data

    .line 248
    :array_1b6
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1b7
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1b8
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1b9
    .array-data 2
        0x5s
        0x80s
    .end array-data

    .line 249
    :array_1ba
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1bb
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1bc
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1bd
    .array-data 2
        0x5s
        0x80s
    .end array-data

    .line 250
    :array_1be
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1bf
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1c0
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1c1
    .array-data 2
        0x5s
        0x80s
    .end array-data

    .line 251
    :array_1c2
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1c3
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1c4
    .array-data 2
        0x5s
        0x80s
    .end array-data

    :array_1c5
    .array-data 2
        0x5s
        0x80s
    .end array-data

    .line 252
    :array_1c6
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1c7
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1c8
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1c9
    .array-data 2
        0x5s
        0x8s
    .end array-data

    .line 253
    :array_1ca
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1cb
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1cc
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1cd
    .array-data 2
        0x5s
        0x8s
    .end array-data

    .line 254
    :array_1ce
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1cf
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1d0
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1d1
    .array-data 2
        0x5s
        0x8s
    .end array-data

    .line 255
    :array_1d2
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1d3
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1d4
    .array-data 2
        0x5s
        0x8s
    .end array-data

    :array_1d5
    .array-data 2
        0x5s
        0x8s
    .end array-data

    .line 256
    :array_1d6
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1d7
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1d8
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1d9
    .array-data 2
        0x5s
        0x9s
    .end array-data

    .line 257
    :array_1da
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1db
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1dc
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1dd
    .array-data 2
        0x5s
        0x9s
    .end array-data

    .line 258
    :array_1de
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1df
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1e0
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1e1
    .array-data 2
        0x5s
        0x9s
    .end array-data

    .line 259
    :array_1e2
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1e3
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1e4
    .array-data 2
        0x5s
        0x9s
    .end array-data

    :array_1e5
    .array-data 2
        0x5s
        0x9s
    .end array-data

    .line 260
    :array_1e6
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1e7
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1e8
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1e9
    .array-data 2
        0x6s
        0x10s
    .end array-data

    .line 261
    :array_1ea
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1eb
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1ec
    .array-data 2
        0x6s
        0x10s
    .end array-data

    :array_1ed
    .array-data 2
        0x6s
        0x10s
    .end array-data

    .line 262
    :array_1ee
    .array-data 2
        0x6s
        0x11s
    .end array-data

    :array_1ef
    .array-data 2
        0x6s
        0x11s
    .end array-data

    :array_1f0
    .array-data 2
        0x6s
        0x11s
    .end array-data

    :array_1f1
    .array-data 2
        0x6s
        0x11s
    .end array-data

    .line 263
    :array_1f2
    .array-data 2
        0x6s
        0x11s
    .end array-data

    :array_1f3
    .array-data 2
        0x6s
        0x11s
    .end array-data

    :array_1f4
    .array-data 2
        0x6s
        0x11s
    .end array-data

    :array_1f5
    .array-data 2
        0x6s
        0x11s
    .end array-data

    .line 264
    :array_1f6
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1f7
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1f8
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1f9
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 265
    :array_1fa
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1fb
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1fc
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1fd
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 266
    :array_1fe
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_1ff
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_200
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_201
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 267
    :array_202
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_203
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_204
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_205
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 268
    :array_206
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_207
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_208
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_209
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 269
    :array_20a
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_20b
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_20c
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_20d
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 270
    :array_20e
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_20f
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_210
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_211
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 271
    :array_212
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_213
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_214
    .array-data 2
        0x4s
        0x4s
    .end array-data

    :array_215
    .array-data 2
        0x4s
        0x4s
    .end array-data

    .line 272
    :array_216
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_217
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_218
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_219
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 273
    :array_21a
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_21b
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_21c
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_21d
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 274
    :array_21e
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_21f
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_220
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_221
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 275
    :array_222
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_223
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_224
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_225
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 276
    :array_226
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_227
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_228
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_229
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 277
    :array_22a
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_22b
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_22c
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_22d
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 278
    :array_22e
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_22f
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_230
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_231
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 279
    :array_232
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_233
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_234
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_235
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 280
    :array_236
    .array-data 2
        0x6s
        0xes
    .end array-data

    :array_237
    .array-data 2
        0x6s
        0xes
    .end array-data

    :array_238
    .array-data 2
        0x6s
        0xes
    .end array-data

    :array_239
    .array-data 2
        0x6s
        0xes
    .end array-data

    .line 281
    :array_23a
    .array-data 2
        0x6s
        0xes
    .end array-data

    :array_23b
    .array-data 2
        0x6s
        0xes
    .end array-data

    :array_23c
    .array-data 2
        0x6s
        0xes
    .end array-data

    :array_23d
    .array-data 2
        0x6s
        0xes
    .end array-data

    .line 282
    :array_23e
    .array-data 2
        0x6s
        0xfs
    .end array-data

    :array_23f
    .array-data 2
        0x6s
        0xfs
    .end array-data

    :array_240
    .array-data 2
        0x6s
        0xfs
    .end array-data

    :array_241
    .array-data 2
        0x6s
        0xfs
    .end array-data

    .line 283
    :array_242
    .array-data 2
        0x6s
        0xfs
    .end array-data

    :array_243
    .array-data 2
        0x6s
        0xfs
    .end array-data

    :array_244
    .array-data 2
        0x6s
        0xfs
    .end array-data

    :array_245
    .array-data 2
        0x6s
        0xfs
    .end array-data

    .line 284
    :array_246
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_247
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_248
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_249
    .array-data 2
        0x5s
        0x40s
    .end array-data

    .line 285
    :array_24a
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_24b
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_24c
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_24d
    .array-data 2
        0x5s
        0x40s
    .end array-data

    .line 286
    :array_24e
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_24f
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_250
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_251
    .array-data 2
        0x5s
        0x40s
    .end array-data

    .line 287
    :array_252
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_253
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_254
    .array-data 2
        0x5s
        0x40s
    .end array-data

    :array_255
    .array-data 2
        0x5s
        0x40s
    .end array-data

    .line 288
    :array_256
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_257
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_258
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_259
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 289
    :array_25a
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_25b
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_25c
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_25d
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 290
    :array_25e
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_25f
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_260
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_261
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 291
    :array_262
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_263
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_264
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_265
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 292
    :array_266
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_267
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_268
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_269
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 293
    :array_26a
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_26b
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_26c
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_26d
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 294
    :array_26e
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_26f
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_270
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_271
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 295
    :array_272
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_273
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_274
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_275
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 296
    :array_276
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_277
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_278
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_279
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 297
    :array_27a
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_27b
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_27c
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_27d
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 298
    :array_27e
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_27f
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_280
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_281
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 299
    :array_282
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_283
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_284
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_285
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 300
    :array_286
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_287
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_288
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_289
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 301
    :array_28a
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_28b
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_28c
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_28d
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 302
    :array_28e
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_28f
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_290
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_291
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 303
    :array_292
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_293
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_294
    .array-data 2
        0x4s
        0x7s
    .end array-data

    :array_295
    .array-data 2
        0x4s
        0x7s
    .end array-data

    .line 311
    :array_296
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_297
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 312
    :array_298
    .array-data 2
        0xcs
        -0x2s
    .end array-data

    :array_299
    .array-data 2
        0xcs
        -0x2s
    .end array-data

    .line 313
    :array_29a
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_29b
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_29c
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_29d
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 314
    :array_29e
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_29f
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a0
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a1
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 315
    :array_2a2
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a3
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a4
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a5
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 316
    :array_2a6
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a7
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a8
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2a9
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 317
    :array_2aa
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2ab
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2ac
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2ad
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 318
    :array_2ae
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2af
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2b0
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2b1
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 319
    :array_2b2
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2b3
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2b4
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_2b5
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 320
    :array_2b6
    .array-data 2
        0xbs
        0x700s
    .end array-data

    :array_2b7
    .array-data 2
        0xbs
        0x700s
    .end array-data

    :array_2b8
    .array-data 2
        0xbs
        0x700s
    .end array-data

    :array_2b9
    .array-data 2
        0xbs
        0x700s
    .end array-data

    .line 321
    :array_2ba
    .array-data 2
        0xcs
        0x7c0s
    .end array-data

    :array_2bb
    .array-data 2
        0xcs
        0x7c0s
    .end array-data

    .line 322
    :array_2bc
    .array-data 2
        0xcs
        0x800s
    .end array-data

    :array_2bd
    .array-data 2
        0xcs
        0x800s
    .end array-data

    .line 323
    :array_2be
    .array-data 2
        0xcs
        0x840s
    .end array-data

    :array_2bf
    .array-data 2
        0xcs
        0x840s
    .end array-data

    .line 324
    :array_2c0
    .array-data 2
        0xcs
        0x880s
    .end array-data

    :array_2c1
    .array-data 2
        0xcs
        0x880s
    .end array-data

    .line 325
    :array_2c2
    .array-data 2
        0xcs
        0x8c0s
    .end array-data

    :array_2c3
    .array-data 2
        0xcs
        0x8c0s
    .end array-data

    .line 326
    :array_2c4
    .array-data 2
        0xcs
        0x900s
    .end array-data

    :array_2c5
    .array-data 2
        0xcs
        0x900s
    .end array-data

    .line 327
    :array_2c6
    .array-data 2
        0xbs
        0x740s
    .end array-data

    :array_2c7
    .array-data 2
        0xbs
        0x740s
    .end array-data

    :array_2c8
    .array-data 2
        0xbs
        0x740s
    .end array-data

    :array_2c9
    .array-data 2
        0xbs
        0x740s
    .end array-data

    .line 328
    :array_2ca
    .array-data 2
        0xbs
        0x780s
    .end array-data

    :array_2cb
    .array-data 2
        0xbs
        0x780s
    .end array-data

    :array_2cc
    .array-data 2
        0xbs
        0x780s
    .end array-data

    :array_2cd
    .array-data 2
        0xbs
        0x780s
    .end array-data

    .line 329
    :array_2ce
    .array-data 2
        0xcs
        0x940s
    .end array-data

    :array_2cf
    .array-data 2
        0xcs
        0x940s
    .end array-data

    .line 330
    :array_2d0
    .array-data 2
        0xcs
        0x980s
    .end array-data

    :array_2d1
    .array-data 2
        0xcs
        0x980s
    .end array-data

    .line 331
    :array_2d2
    .array-data 2
        0xcs
        0x9c0s
    .end array-data

    :array_2d3
    .array-data 2
        0xcs
        0x9c0s
    .end array-data

    .line 332
    :array_2d4
    .array-data 2
        0xcs
        0xa00s
    .end array-data

    :array_2d5
    .array-data 2
        0xcs
        0xa00s
    .end array-data

    .line 333
    :array_2d6
    .array-data 2
        0xas
        0x12s
    .end array-data

    :array_2d7
    .array-data 2
        0xas
        0x12s
    .end array-data

    :array_2d8
    .array-data 2
        0xas
        0x12s
    .end array-data

    :array_2d9
    .array-data 2
        0xas
        0x12s
    .end array-data

    .line 334
    :array_2da
    .array-data 2
        0xas
        0x12s
    .end array-data

    :array_2db
    .array-data 2
        0xas
        0x12s
    .end array-data

    :array_2dc
    .array-data 2
        0xas
        0x12s
    .end array-data

    :array_2dd
    .array-data 2
        0xas
        0x12s
    .end array-data

    .line 335
    :array_2de
    .array-data 2
        0xcs
        0x34s
    .end array-data

    :array_2df
    .array-data 2
        0xcs
        0x34s
    .end array-data

    .line 336
    :array_2e0
    .array-data 2
        0xds
        0x280s
    .end array-data

    .line 337
    :array_2e1
    .array-data 2
        0xds
        0x2c0s
    .end array-data

    .line 338
    :array_2e2
    .array-data 2
        0xds
        0x300s
    .end array-data

    .line 339
    :array_2e3
    .array-data 2
        0xds
        0x340s
    .end array-data

    .line 340
    :array_2e4
    .array-data 2
        0xcs
        0x37s
    .end array-data

    :array_2e5
    .array-data 2
        0xcs
        0x37s
    .end array-data

    .line 341
    :array_2e6
    .array-data 2
        0xcs
        0x38s
    .end array-data

    :array_2e7
    .array-data 2
        0xcs
        0x38s
    .end array-data

    .line 342
    :array_2e8
    .array-data 2
        0xds
        0x500s
    .end array-data

    .line 343
    :array_2e9
    .array-data 2
        0xds
        0x540s
    .end array-data

    .line 344
    :array_2ea
    .array-data 2
        0xds
        0x580s
    .end array-data

    .line 345
    :array_2eb
    .array-data 2
        0xds
        0x5c0s
    .end array-data

    .line 346
    :array_2ec
    .array-data 2
        0xcs
        0x3bs
    .end array-data

    :array_2ed
    .array-data 2
        0xcs
        0x3bs
    .end array-data

    .line 347
    :array_2ee
    .array-data 2
        0xcs
        0x3cs
    .end array-data

    :array_2ef
    .array-data 2
        0xcs
        0x3cs
    .end array-data

    .line 348
    :array_2f0
    .array-data 2
        0xds
        0x600s
    .end array-data

    .line 349
    :array_2f1
    .array-data 2
        0xds
        0x640s
    .end array-data

    .line 350
    :array_2f2
    .array-data 2
        0xbs
        0x18s
    .end array-data

    :array_2f3
    .array-data 2
        0xbs
        0x18s
    .end array-data

    :array_2f4
    .array-data 2
        0xbs
        0x18s
    .end array-data

    :array_2f5
    .array-data 2
        0xbs
        0x18s
    .end array-data

    .line 351
    :array_2f6
    .array-data 2
        0xbs
        0x19s
    .end array-data

    :array_2f7
    .array-data 2
        0xbs
        0x19s
    .end array-data

    :array_2f8
    .array-data 2
        0xbs
        0x19s
    .end array-data

    :array_2f9
    .array-data 2
        0xbs
        0x19s
    .end array-data

    .line 352
    :array_2fa
    .array-data 2
        0xds
        0x680s
    .end array-data

    .line 353
    :array_2fb
    .array-data 2
        0xds
        0x6c0s
    .end array-data

    .line 354
    :array_2fc
    .array-data 2
        0xcs
        0x140s
    .end array-data

    :array_2fd
    .array-data 2
        0xcs
        0x140s
    .end array-data

    .line 355
    :array_2fe
    .array-data 2
        0xcs
        0x180s
    .end array-data

    :array_2ff
    .array-data 2
        0xcs
        0x180s
    .end array-data

    .line 356
    :array_300
    .array-data 2
        0xcs
        0x1c0s
    .end array-data

    :array_301
    .array-data 2
        0xcs
        0x1c0s
    .end array-data

    .line 357
    :array_302
    .array-data 2
        0xds
        0x200s
    .end array-data

    .line 358
    :array_303
    .array-data 2
        0xds
        0x240s
    .end array-data

    .line 359
    :array_304
    .array-data 2
        0xcs
        0x35s
    .end array-data

    :array_305
    .array-data 2
        0xcs
        0x35s
    .end array-data

    .line 360
    :array_306
    .array-data 2
        0xcs
        0x36s
    .end array-data

    :array_307
    .array-data 2
        0xcs
        0x36s
    .end array-data

    .line 361
    :array_308
    .array-data 2
        0xds
        0x380s
    .end array-data

    .line 362
    :array_309
    .array-data 2
        0xds
        0x3c0s
    .end array-data

    .line 363
    :array_30a
    .array-data 2
        0xds
        0x400s
    .end array-data

    .line 364
    :array_30b
    .array-data 2
        0xds
        0x440s
    .end array-data

    .line 365
    :array_30c
    .array-data 2
        0xds
        0x480s
    .end array-data

    .line 366
    :array_30d
    .array-data 2
        0xds
        0x4c0s
    .end array-data

    .line 367
    :array_30e
    .array-data 2
        0xas
        0x40s
    .end array-data

    :array_30f
    .array-data 2
        0xas
        0x40s
    .end array-data

    :array_310
    .array-data 2
        0xas
        0x40s
    .end array-data

    :array_311
    .array-data 2
        0xas
        0x40s
    .end array-data

    .line 368
    :array_312
    .array-data 2
        0xas
        0x40s
    .end array-data

    :array_313
    .array-data 2
        0xas
        0x40s
    .end array-data

    :array_314
    .array-data 2
        0xas
        0x40s
    .end array-data

    :array_315
    .array-data 2
        0xas
        0x40s
    .end array-data

    .line 372
    :array_316
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_317
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_318
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_319
    .array-data 2
        0x8s
        0xds
    .end array-data

    .line 373
    :array_31a
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_31b
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_31c
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_31d
    .array-data 2
        0x8s
        0xds
    .end array-data

    .line 374
    :array_31e
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_31f
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_320
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_321
    .array-data 2
        0x8s
        0xds
    .end array-data

    .line 375
    :array_322
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_323
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_324
    .array-data 2
        0x8s
        0xds
    .end array-data

    :array_325
    .array-data 2
        0x8s
        0xds
    .end array-data

    .line 376
    :array_326
    .array-data 2
        0xbs
        0x17s
    .end array-data

    :array_327
    .array-data 2
        0xbs
        0x17s
    .end array-data

    .line 377
    :array_328
    .array-data 2
        0xcs
        0x32s
    .end array-data

    .line 378
    :array_329
    .array-data 2
        0xcs
        0x33s
    .end array-data

    .line 379
    :array_32a
    .array-data 2
        0xcs
        0x2cs
    .end array-data

    .line 380
    :array_32b
    .array-data 2
        0xcs
        0x2ds
    .end array-data

    .line 381
    :array_32c
    .array-data 2
        0xcs
        0x2es
    .end array-data

    .line 382
    :array_32d
    .array-data 2
        0xcs
        0x2fs
    .end array-data

    .line 383
    :array_32e
    .array-data 2
        0xcs
        0x39s
    .end array-data

    .line 384
    :array_32f
    .array-data 2
        0xcs
        0x3as
    .end array-data

    .line 385
    :array_330
    .array-data 2
        0xcs
        0x3ds
    .end array-data

    .line 386
    :array_331
    .array-data 2
        0xcs
        0x100s
    .end array-data

    .line 387
    :array_332
    .array-data 2
        0xas
        0x10s
    .end array-data

    :array_333
    .array-data 2
        0xas
        0x10s
    .end array-data

    :array_334
    .array-data 2
        0xas
        0x10s
    .end array-data

    :array_335
    .array-data 2
        0xas
        0x10s
    .end array-data

    .line 388
    :array_336
    .array-data 2
        0xas
        0x11s
    .end array-data

    :array_337
    .array-data 2
        0xas
        0x11s
    .end array-data

    :array_338
    .array-data 2
        0xas
        0x11s
    .end array-data

    :array_339
    .array-data 2
        0xas
        0x11s
    .end array-data

    .line 389
    :array_33a
    .array-data 2
        0xcs
        0x30s
    .end array-data

    .line 390
    :array_33b
    .array-data 2
        0xcs
        0x31s
    .end array-data

    .line 391
    :array_33c
    .array-data 2
        0xcs
        0x3es
    .end array-data

    .line 392
    :array_33d
    .array-data 2
        0xcs
        0x3fs
    .end array-data

    .line 393
    :array_33e
    .array-data 2
        0xcs
        0x1es
    .end array-data

    .line 394
    :array_33f
    .array-data 2
        0xcs
        0x1fs
    .end array-data

    .line 395
    :array_340
    .array-data 2
        0xcs
        0x20s
    .end array-data

    .line 396
    :array_341
    .array-data 2
        0xcs
        0x21s
    .end array-data

    .line 397
    :array_342
    .array-data 2
        0xcs
        0x28s
    .end array-data

    .line 398
    :array_343
    .array-data 2
        0xcs
        0x29s
    .end array-data

    .line 399
    :array_344
    .array-data 2
        0xbs
        0x16s
    .end array-data

    :array_345
    .array-data 2
        0xbs
        0x16s
    .end array-data

    .line 400
    :array_346
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_347
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_348
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_349
    .array-data 2
        0x8s
        0xes
    .end array-data

    .line 401
    :array_34a
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_34b
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_34c
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_34d
    .array-data 2
        0x8s
        0xes
    .end array-data

    .line 402
    :array_34e
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_34f
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_350
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_351
    .array-data 2
        0x8s
        0xes
    .end array-data

    .line 403
    :array_352
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_353
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_354
    .array-data 2
        0x8s
        0xes
    .end array-data

    :array_355
    .array-data 2
        0x8s
        0xes
    .end array-data

    .line 404
    :array_356
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_357
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_358
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_359
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 405
    :array_35a
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_35b
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_35c
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_35d
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 406
    :array_35e
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_35f
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_360
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_361
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 407
    :array_362
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_363
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_364
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_365
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 408
    :array_366
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_367
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_368
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_369
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 409
    :array_36a
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_36b
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_36c
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_36d
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 410
    :array_36e
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_36f
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_370
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_371
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 411
    :array_372
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_373
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_374
    .array-data 2
        0x7s
        0xas
    .end array-data

    :array_375
    .array-data 2
        0x7s
        0xas
    .end array-data

    .line 412
    :array_376
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_377
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_378
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_379
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 413
    :array_37a
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_37b
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_37c
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_37d
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 414
    :array_37e
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_37f
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_380
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_381
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 415
    :array_382
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_383
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_384
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_385
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 416
    :array_386
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_387
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_388
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_389
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 417
    :array_38a
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_38b
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_38c
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_38d
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 418
    :array_38e
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_38f
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_390
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_391
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 419
    :array_392
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_393
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_394
    .array-data 2
        0x7s
        0xbs
    .end array-data

    :array_395
    .array-data 2
        0x7s
        0xbs
    .end array-data

    .line 420
    :array_396
    .array-data 2
        0x9s
        0xfs
    .end array-data

    :array_397
    .array-data 2
        0x9s
        0xfs
    .end array-data

    :array_398
    .array-data 2
        0x9s
        0xfs
    .end array-data

    :array_399
    .array-data 2
        0x9s
        0xfs
    .end array-data

    .line 421
    :array_39a
    .array-data 2
        0x9s
        0xfs
    .end array-data

    :array_39b
    .array-data 2
        0x9s
        0xfs
    .end array-data

    :array_39c
    .array-data 2
        0x9s
        0xfs
    .end array-data

    :array_39d
    .array-data 2
        0x9s
        0xfs
    .end array-data

    .line 422
    :array_39e
    .array-data 2
        0xcs
        0x80s
    .end array-data

    .line 423
    :array_39f
    .array-data 2
        0xcs
        0xc0s
    .end array-data

    .line 424
    :array_3a0
    .array-data 2
        0xcs
        0x1as
    .end array-data

    .line 425
    :array_3a1
    .array-data 2
        0xcs
        0x1bs
    .end array-data

    .line 426
    :array_3a2
    .array-data 2
        0xcs
        0x1cs
    .end array-data

    .line 427
    :array_3a3
    .array-data 2
        0xcs
        0x1ds
    .end array-data

    .line 428
    :array_3a4
    .array-data 2
        0xbs
        0x13s
    .end array-data

    :array_3a5
    .array-data 2
        0xbs
        0x13s
    .end array-data

    .line 429
    :array_3a6
    .array-data 2
        0xbs
        0x14s
    .end array-data

    :array_3a7
    .array-data 2
        0xbs
        0x14s
    .end array-data

    .line 430
    :array_3a8
    .array-data 2
        0xcs
        0x22s
    .end array-data

    .line 431
    :array_3a9
    .array-data 2
        0xcs
        0x23s
    .end array-data

    .line 432
    :array_3aa
    .array-data 2
        0xcs
        0x24s
    .end array-data

    .line 433
    :array_3ab
    .array-data 2
        0xcs
        0x25s
    .end array-data

    .line 434
    :array_3ac
    .array-data 2
        0xcs
        0x26s
    .end array-data

    .line 435
    :array_3ad
    .array-data 2
        0xcs
        0x27s
    .end array-data

    .line 436
    :array_3ae
    .array-data 2
        0xbs
        0x15s
    .end array-data

    :array_3af
    .array-data 2
        0xbs
        0x15s
    .end array-data

    .line 437
    :array_3b0
    .array-data 2
        0xcs
        0x2as
    .end array-data

    .line 438
    :array_3b1
    .array-data 2
        0xcs
        0x2bs
    .end array-data

    .line 440
    :array_3b2
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3b3
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3b4
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3b5
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 441
    :array_3b6
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3b7
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3b8
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3b9
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 442
    :array_3ba
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3bb
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3bc
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3bd
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 443
    :array_3be
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3bf
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c0
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c1
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 444
    :array_3c2
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c3
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c4
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c5
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 445
    :array_3c6
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c7
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c8
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3c9
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 446
    :array_3ca
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3cb
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3cc
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3cd
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 447
    :array_3ce
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3cf
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3d0
    .array-data 2
        0x7s
        0xcs
    .end array-data

    :array_3d1
    .array-data 2
        0x7s
        0xcs
    .end array-data

    .line 451
    :array_3d2
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_3d3
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_3d4
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    :array_3d5
    .array-data 2
        -0x1s
        -0x1s
    .end array-data

    .line 452
    :array_3d6
    .array-data 2
        0x6s
        0x9s
    .end array-data

    .line 453
    :array_3d7
    .array-data 2
        0x6s
        0x8s
    .end array-data

    .line 454
    :array_3d8
    .array-data 2
        0x5s
        0x7s
    .end array-data

    :array_3d9
    .array-data 2
        0x5s
        0x7s
    .end array-data

    .line 455
    :array_3da
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_3db
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_3dc
    .array-data 2
        0x4s
        0x6s
    .end array-data

    :array_3dd
    .array-data 2
        0x4s
        0x6s
    .end array-data

    .line 456
    :array_3de
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_3df
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_3e0
    .array-data 2
        0x4s
        0x5s
    .end array-data

    :array_3e1
    .array-data 2
        0x4s
        0x5s
    .end array-data

    .line 457
    :array_3e2
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_3e3
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_3e4
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_3e5
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 458
    :array_3e6
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_3e7
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_3e8
    .array-data 2
        0x3s
        0x1s
    .end array-data

    :array_3e9
    .array-data 2
        0x3s
        0x1s
    .end array-data

    .line 459
    :array_3ea
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_3eb
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_3ec
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_3ed
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 460
    :array_3ee
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_3ef
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_3f0
    .array-data 2
        0x3s
        0x4s
    .end array-data

    :array_3f1
    .array-data 2
        0x3s
        0x4s
    .end array-data

    .line 461
    :array_3f2
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3f3
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3f4
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3f5
    .array-data 2
        0x2s
        0x3s
    .end array-data

    .line 462
    :array_3f6
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3f7
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3f8
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3f9
    .array-data 2
        0x2s
        0x3s
    .end array-data

    .line 463
    :array_3fa
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3fb
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3fc
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3fd
    .array-data 2
        0x2s
        0x3s
    .end array-data

    .line 464
    :array_3fe
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_3ff
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_400
    .array-data 2
        0x2s
        0x3s
    .end array-data

    :array_401
    .array-data 2
        0x2s
        0x3s
    .end array-data

    .line 465
    :array_402
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_403
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_404
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_405
    .array-data 2
        0x2s
        0x2s
    .end array-data

    .line 466
    :array_406
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_407
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_408
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_409
    .array-data 2
        0x2s
        0x2s
    .end array-data

    .line 467
    :array_40a
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_40b
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_40c
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_40d
    .array-data 2
        0x2s
        0x2s
    .end array-data

    .line 468
    :array_40e
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_40f
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_410
    .array-data 2
        0x2s
        0x2s
    .end array-data

    :array_411
    .array-data 2
        0x2s
        0x2s
    .end array-data
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;IZZIIZZ)V
    .locals 5
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "encodingA"    # I
    .param p3, "endOfLineA"    # Z
    .param p4, "byteAlignA"    # Z
    .param p5, "columnsA"    # I
    .param p6, "rowsA"    # I
    .param p7, "endOfBlockA"    # Z
    .param p8, "blackA"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 515
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 516
    iput p2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    .line 517
    iput-boolean p3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfLine:Z

    .line 518
    iput-boolean p4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->byteAlign:Z

    .line 519
    iput p5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    .line 520
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v0, v1, :cond_0

    .line 521
    iput v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    .line 523
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    add-int/lit8 v0, v0, 0x4

    if-gtz v0, :cond_1

    .line 524
    const v0, 0x7ffffffb

    iput v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    .line 526
    :cond_1
    iput p6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->rows:I

    .line 527
    iput-boolean p7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    .line 528
    iput-boolean p8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->black:Z

    .line 529
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    add-int/lit8 v0, v0, 0x3

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    .line 530
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    add-int/lit8 v0, v0, 0x2

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    .line 532
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    .line 533
    iput v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    .line 534
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-gez v0, :cond_2

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->nextLine2D:Z

    .line 535
    iput v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    .line 536
    iget-object v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aput-short v2, v0, v2

    .line 537
    iget-object v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget-object v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    const/4 v3, 0x2

    iget v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v4, v4

    aput-short v4, v2, v3

    aput-short v4, v0, v1

    .line 538
    iput v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 540
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->buf:I

    .line 541
    return-void

    :cond_2
    move v0, v2

    .line 534
    goto :goto_0
.end method

.method private getBlackCode()S
    .locals 10

    .prologue
    const/16 v9, 0xc

    const/4 v6, 0x6

    const/16 v8, 0xd

    const/4 v7, 0x0

    const/4 v4, 0x1

    .line 1026
    const/4 v1, 0x0

    .line 1027
    .local v1, "code":S
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    if-eqz v5, :cond_2

    .line 1028
    invoke-virtual {p0, v8}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 1029
    shr-int/lit8 v5, v1, 0x7

    if-nez v5, :cond_0

    .line 1030
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab1:[[S

    aget-object v5, v5, v1

    aget-short v0, v5, v7

    .line 1031
    .local v0, "bits":I
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab1:[[S

    aget-object v5, v5, v1

    aget-short v3, v5, v4

    .line 1039
    .local v3, "val":I
    :goto_0
    if-lez v0, :cond_3

    .line 1040
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 1041
    int-to-short v4, v3

    .line 1082
    .end local v0    # "bits":I
    .end local v3    # "val":I
    :goto_1
    return v4

    .line 1032
    :cond_0
    shr-int/lit8 v5, v1, 0x9

    if-nez v5, :cond_1

    .line 1033
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab2:[[S

    shr-int/lit8 v6, v1, 0x1

    add-int/lit8 v6, v6, -0x40

    aget-object v5, v5, v6

    aget-short v0, v5, v7

    .line 1034
    .restart local v0    # "bits":I
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab2:[[S

    shr-int/lit8 v6, v1, 0x1

    add-int/lit8 v6, v6, -0x40

    aget-object v5, v5, v6

    aget-short v3, v5, v4

    .line 1035
    .restart local v3    # "val":I
    goto :goto_0

    .line 1036
    .end local v0    # "bits":I
    .end local v3    # "val":I
    :cond_1
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab3:[[S

    shr-int/lit8 v6, v1, 0x7

    aget-object v5, v5, v6

    aget-short v0, v5, v7

    .line 1037
    .restart local v0    # "bits":I
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab3:[[S

    shr-int/lit8 v6, v1, 0x7

    aget-object v5, v5, v6

    aget-short v3, v5, v4

    .restart local v3    # "val":I
    goto :goto_0

    .line 1044
    .end local v0    # "bits":I
    .end local v3    # "val":I
    :cond_2
    const/4 v2, 0x2

    .local v2, "n":I
    :goto_2
    if-le v2, v6, :cond_4

    .line 1054
    const/4 v2, 0x7

    :goto_3
    if-le v2, v9, :cond_7

    .line 1066
    const/16 v2, 0xa

    :goto_4
    if-le v2, v8, :cond_a

    .line 1077
    .end local v2    # "n":I
    :cond_3
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getPos()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Bad black code ("

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1078
    const-string v7, ") in CCITTFax stream"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1077
    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1081
    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    goto :goto_1

    .line 1045
    .restart local v2    # "n":I
    :cond_4
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 1046
    if-ge v2, v6, :cond_5

    .line 1047
    rsub-int/lit8 v5, v2, 0x6

    shl-int v5, v1, v5

    int-to-short v1, v5

    .line 1049
    :cond_5
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab3:[[S

    aget-object v5, v5, v1

    aget-short v5, v5, v7

    if-ne v5, v2, :cond_6

    .line 1050
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 1051
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab3:[[S

    aget-object v5, v5, v1

    aget-short v4, v5, v4

    goto :goto_1

    .line 1044
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1055
    :cond_7
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 1056
    if-ge v2, v9, :cond_8

    .line 1057
    rsub-int/lit8 v5, v2, 0xc

    shl-int v5, v1, v5

    int-to-short v1, v5

    .line 1059
    :cond_8
    const/16 v5, 0x40

    if-lt v1, v5, :cond_9

    .line 1060
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab2:[[S

    add-int/lit8 v6, v1, -0x40

    aget-object v5, v5, v6

    aget-short v5, v5, v7

    if-ne v5, v2, :cond_9

    .line 1061
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 1062
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab2:[[S

    add-int/lit8 v6, v1, -0x40

    aget-object v5, v5, v6

    aget-short v4, v5, v4

    goto/16 :goto_1

    .line 1054
    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1067
    :cond_a
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 1068
    if-ge v2, v8, :cond_b

    .line 1069
    rsub-int/lit8 v5, v2, 0xd

    shl-int v5, v1, v5

    int-to-short v1, v5

    .line 1071
    :cond_b
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab1:[[S

    aget-object v5, v5, v1

    aget-short v5, v5, v7

    if-ne v5, v2, :cond_c

    .line 1072
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 1073
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab1:[[S

    aget-object v5, v5, v1

    aget-short v4, v5, v4

    goto/16 :goto_1

    .line 1066
    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4
.end method

.method private getTwoDimCode()S
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x7

    const/4 v3, 0x0

    .line 948
    const/4 v0, 0x0

    .line 949
    .local v0, "code":S
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    if-eqz v2, :cond_0

    .line 950
    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v0

    .line 951
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    aget-object v2, v2, v0

    aget-short v2, v2, v3

    if-lez v2, :cond_1

    .line 952
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    aget-object v2, v2, v0

    aget-short v2, v2, v3

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 953
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    aget-object v2, v2, v0

    aget-short v2, v2, v5

    .line 969
    :goto_0
    return v2

    .line 956
    :cond_0
    const/4 v1, 0x1

    .local v1, "n":I
    :goto_1
    if-le v1, v4, :cond_2

    .line 967
    .end local v1    # "n":I
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getPos()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad two dim code ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 968
    const-string v4, ") in CCITTFax stream"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 967
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 969
    const/4 v2, -0x1

    goto :goto_0

    .line 957
    .restart local v1    # "n":I
    :cond_2
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v0

    .line 958
    if-ge v1, v4, :cond_3

    .line 959
    rsub-int/lit8 v2, v1, 0x7

    shl-int v2, v0, v2

    int-to-short v0, v2

    .line 961
    :cond_3
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    aget-object v2, v2, v0

    aget-short v2, v2, v3

    if-ne v2, v1, :cond_4

    .line 962
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 963
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    aget-object v2, v2, v0

    aget-short v2, v2, v5

    goto :goto_0

    .line 956
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private getWhiteCode()S
    .locals 9

    .prologue
    const/16 v8, 0x9

    const/16 v6, 0xc

    const/4 v7, 0x0

    const/4 v4, 0x1

    .line 977
    const/4 v1, 0x0

    .line 978
    .local v1, "code":S
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    if-eqz v5, :cond_1

    .line 979
    invoke-virtual {p0, v6}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 980
    shr-int/lit8 v5, v1, 0x5

    if-nez v5, :cond_0

    .line 981
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab1:[[S

    aget-object v5, v5, v1

    aget-short v0, v5, v7

    .line 982
    .local v0, "bits":I
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab1:[[S

    aget-object v5, v5, v1

    aget-short v3, v5, v4

    .line 987
    .local v3, "val":I
    :goto_0
    if-lez v0, :cond_2

    .line 988
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 989
    int-to-short v4, v3

    .line 1018
    .end local v0    # "bits":I
    .end local v3    # "val":I
    :goto_1
    return v4

    .line 984
    :cond_0
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab2:[[S

    shr-int/lit8 v6, v1, 0x3

    aget-object v5, v5, v6

    aget-short v0, v5, v7

    .line 985
    .restart local v0    # "bits":I
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab2:[[S

    shr-int/lit8 v6, v1, 0x3

    aget-object v5, v5, v6

    aget-short v3, v5, v4

    .restart local v3    # "val":I
    goto :goto_0

    .line 992
    .end local v0    # "bits":I
    .end local v3    # "val":I
    :cond_1
    const/4 v2, 0x1

    .local v2, "n":I
    :goto_2
    if-le v2, v8, :cond_3

    .line 1002
    const/16 v2, 0xb

    :goto_3
    if-le v2, v6, :cond_6

    .line 1013
    .end local v2    # "n":I
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getPos()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Bad white code ("

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1014
    const-string v7, ") in CCITTFax stream"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1013
    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1017
    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    goto :goto_1

    .line 993
    .restart local v2    # "n":I
    :cond_3
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 994
    if-ge v2, v8, :cond_4

    .line 995
    rsub-int/lit8 v5, v2, 0x9

    shl-int v5, v1, v5

    int-to-short v1, v5

    .line 997
    :cond_4
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab2:[[S

    aget-object v5, v5, v1

    aget-short v5, v5, v7

    if-ne v5, v2, :cond_5

    .line 998
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 999
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab2:[[S

    aget-object v5, v5, v1

    aget-short v4, v5, v4

    goto :goto_1

    .line 992
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1003
    :cond_6
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 1004
    if-ge v2, v6, :cond_7

    .line 1005
    rsub-int/lit8 v5, v2, 0xc

    shl-int v5, v1, v5

    int-to-short v1, v5

    .line 1007
    :cond_7
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab1:[[S

    aget-object v5, v5, v1

    aget-short v5, v5, v7

    if-ne v5, v2, :cond_8

    .line 1008
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 1009
    sget-object v5, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab1:[[S

    aget-object v5, v5, v1

    aget-short v4, v5, v4

    goto :goto_1

    .line 1002
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method


# virtual methods
.method eatBits(I)V
    .locals 1
    .param p1, "n"    # I

    .prologue
    .line 1106
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    if-gez v0, :cond_0

    .line 1107
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    .line 1109
    :cond_0
    return-void
.end method

.method getBlackIs1()Z
    .locals 1

    .prologue
    .line 1155
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->black:Z

    return v0
.end method

.method getChar()I
    .locals 2

    .prologue
    .line 578
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookChar()I

    move-result v0

    .line 579
    .local v0, "c":I
    const/4 v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->buf:I

    .line 580
    return v0
.end method

.method getColumns()I
    .locals 1

    .prologue
    .line 1159
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    return v0
.end method

.method getEncoding()I
    .locals 1

    .prologue
    .line 1163
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    return v0
.end method

.method getNextRow()I
    .locals 11

    .prologue
    .line 677
    const/4 v4, 0x0

    .line 678
    .local v4, "err":Z
    iget-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->nextLine2D:Z

    if-eqz v7, :cond_1a

    .line 697
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aget-short v7, v7, v6

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-lt v7, v8, :cond_a

    .line 700
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget-object v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    add-int/lit8 v9, v6, 0x1

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v10, v10

    aput-short v10, v8, v9

    aput-short v10, v7, v6

    .line 701
    const/4 v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 702
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    const/4 v8, 0x0

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    const/4 v0, 0x0

    aput-short v0, v7, v8

    .line 704
    .local v0, "a0New":S
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getTwoDimCode()S

    move-result v1

    .line 705
    .local v1, "code1":S
    packed-switch v1, :pswitch_data_0

    .line 825
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getPos()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Bad 2D code "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " in CCITTFax stream"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 826
    const/4 v4, 0x1

    .line 829
    :cond_1
    :goto_1
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    .line 703
    if-lt v7, v8, :cond_0

    .line 856
    .end local v0    # "a0New":S
    .end local v6    # "i":I
    :cond_2
    :goto_2
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-eq v7, v8, :cond_3

    .line 857
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getPos()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "CCITTFax row is wrong length ("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v9, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 859
    :goto_3
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-gt v7, v8, :cond_1e

    .line 862
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v9, v9

    aput-short v9, v7, v8

    .line 863
    const/4 v4, 0x1

    .line 867
    :cond_3
    iget-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->byteAlign:Z

    if-eqz v7, :cond_4

    .line 868
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    and-int/lit8 v7, v7, -0x8

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    .line 873
    :cond_4
    const/4 v5, 0x0

    .line 874
    .local v5, "gotEOL":Z
    iget-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    if-nez v7, :cond_1f

    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->rows:I

    add-int/lit8 v8, v8, -0x1

    if-ne v7, v8, :cond_1f

    .line 875
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    .line 891
    :cond_5
    :goto_4
    iget-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    if-nez v7, :cond_6

    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-lez v7, :cond_6

    .line 892
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v7

    if-nez v7, :cond_22

    const/4 v7, 0x1

    :goto_5
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->nextLine2D:Z

    .line 893
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 897
    :cond_6
    iget-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    if-eqz v7, :cond_26

    if-eqz v5, :cond_26

    .line 898
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 899
    const/4 v7, 0x1

    if-ne v1, v7, :cond_9

    .line 900
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 901
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-lez v7, :cond_7

    .line 902
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    .line 903
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 905
    :cond_7
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-ltz v7, :cond_8

    .line 906
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_6
    const/4 v7, 0x4

    if-lt v6, v7, :cond_23

    .line 918
    .end local v6    # "i":I
    :cond_8
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    .line 940
    :cond_9
    :goto_7
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v7, v7, 0x1

    .end local v5    # "gotEOL":Z
    :goto_8
    return v7

    .line 698
    .end local v1    # "code1":S
    .restart local v6    # "i":I
    :cond_a
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget-object v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aget-short v8, v8, v6

    aput-short v8, v7, v6

    .line 697
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 707
    .restart local v0    # "a0New":S
    .restart local v1    # "code1":S
    :pswitch_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 708
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v8, v8, 0x1

    aget-short v0, v7, v8

    .line 709
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto/16 :goto_1

    .line 713
    :pswitch_1
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    and-int/lit8 v7, v7, 0x1

    if-nez v7, :cond_e

    .line 714
    const/4 v2, 0x0

    .local v2, "code2":S
    move v1, v2

    .line 716
    .end local v1    # "code1":S
    :cond_b
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getWhiteCode()S

    move-result v3

    .local v3, "code3":S
    add-int v7, v1, v3

    int-to-short v1, v7

    .line 717
    .restart local v1    # "code1":S
    const/16 v7, 0x40

    .line 715
    if-ge v3, v7, :cond_b

    .line 719
    :cond_c
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getBlackCode()S

    move-result v3

    add-int v7, v2, v3

    int-to-short v2, v7

    .line 720
    const/16 v7, 0x40

    .line 718
    if-ge v3, v7, :cond_c

    .line 730
    :goto_9
    if-gtz v1, :cond_d

    if-lez v2, :cond_1

    .line 731
    :cond_d
    add-int v7, v0, v1

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-gt v7, v8, :cond_11

    .line 732
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    add-int v9, v0, v1

    int-to-short v9, v9

    aput-short v9, v7, v8

    .line 736
    :goto_a
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 737
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v7, v7, v8

    add-int/2addr v7, v2

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-gt v7, v8, :cond_12

    .line 738
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v9, v9, v10

    add-int/2addr v9, v2

    int-to-short v9, v9

    aput-short v9, v7, v8

    .line 742
    :goto_b
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 743
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v0, v7, v8

    .line 744
    :goto_c
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 745
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_c

    .line 722
    .end local v2    # "code2":S
    .end local v3    # "code3":S
    :cond_e
    const/4 v2, 0x0

    .restart local v2    # "code2":S
    move v1, v2

    .line 724
    .end local v1    # "code1":S
    :cond_f
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getBlackCode()S

    move-result v3

    .restart local v3    # "code3":S
    add-int v7, v1, v3

    int-to-short v1, v7

    .line 725
    .restart local v1    # "code1":S
    const/16 v7, 0x40

    .line 723
    if-ge v3, v7, :cond_f

    .line 727
    :cond_10
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getWhiteCode()S

    move-result v3

    add-int v7, v2, v3

    int-to-short v2, v7

    .line 728
    const/16 v7, 0x40

    .line 726
    if-ge v3, v7, :cond_10

    goto :goto_9

    .line 734
    :cond_11
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v9, v9

    aput-short v9, v7, v8

    goto :goto_a

    .line 740
    :cond_12
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v9, v9

    aput-short v9, v7, v8

    goto :goto_b

    .line 750
    .end local v2    # "code2":S
    .end local v3    # "code3":S
    :pswitch_2
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_13

    .line 751
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v0, v9, v10

    .end local v0    # "a0New":S
    aput-short v0, v7, v8

    .line 752
    .restart local v0    # "a0New":S
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 753
    :goto_d
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 754
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_d

    .line 757
    :cond_13
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 759
    goto/16 :goto_1

    .line 761
    :pswitch_3
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    add-int/lit8 v7, v7, 0x1

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_14

    .line 762
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v9, v9, v10

    add-int/lit8 v9, v9, 0x1

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 763
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 764
    :goto_e
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 765
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_e

    .line 768
    :cond_14
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 770
    goto/16 :goto_1

    .line 772
    :pswitch_4
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    add-int/lit8 v7, v7, -0x1

    if-gt v7, v0, :cond_15

    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    if-nez v7, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    const/4 v8, 0x1

    if-ne v7, v8, :cond_1

    .line 773
    :cond_15
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v9, v9, v10

    add-int/lit8 v9, v9, -0x1

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 774
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, -0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 775
    :goto_f
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 776
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_f

    .line 781
    :pswitch_5
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    add-int/lit8 v7, v7, 0x2

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_16

    .line 782
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v9, v9, v10

    add-int/lit8 v9, v9, 0x2

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 783
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 784
    :goto_10
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 785
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_10

    .line 788
    :cond_16
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 790
    goto/16 :goto_1

    .line 792
    :pswitch_6
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    add-int/lit8 v7, v7, -0x2

    if-gt v7, v0, :cond_17

    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    if-nez v7, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    const/4 v8, 0x2

    if-ne v7, v8, :cond_1

    .line 793
    :cond_17
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v9, v9, v10

    add-int/lit8 v9, v9, -0x2

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 794
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, -0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 795
    :goto_11
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 796
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_11

    .line 801
    :pswitch_7
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    add-int/lit8 v7, v7, 0x3

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_18

    .line 802
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v9, v9, v10

    add-int/lit8 v9, v9, 0x3

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 803
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 804
    :goto_12
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 805
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_12

    .line 808
    :cond_18
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 810
    goto/16 :goto_1

    .line 812
    :pswitch_8
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    add-int/lit8 v7, v7, -0x3

    if-gt v7, v0, :cond_19

    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    if-nez v7, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    const/4 v8, 0x3

    if-ne v7, v8, :cond_1

    .line 813
    :cond_19
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v9, v9, v10

    add-int/lit8 v9, v9, -0x3

    int-to-short v0, v9

    aput-short v0, v7, v8

    .line 814
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, -0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    .line 815
    :goto_13
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    if-gt v7, v0, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->refLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_1

    .line 816
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->b1:I

    goto :goto_13

    .line 821
    :pswitch_9
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    .line 822
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    const/4 v8, 0x0

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    iget v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v9, v9

    aput-short v9, v7, v8

    .line 823
    const/4 v7, -0x1

    goto/16 :goto_8

    .line 833
    .end local v0    # "a0New":S
    .end local v1    # "code1":S
    .end local v6    # "i":I
    :cond_1a
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    const/4 v8, 0x0

    iput v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    const/4 v9, 0x0

    aput-short v9, v7, v8

    .line 835
    :cond_1b
    const/4 v1, 0x0

    .line 837
    .restart local v1    # "code1":S
    :cond_1c
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getWhiteCode()S

    move-result v3

    .restart local v3    # "code3":S
    add-int v7, v1, v3

    int-to-short v1, v7

    .line 838
    const/16 v7, 0x40

    .line 836
    if-ge v3, v7, :cond_1c

    .line 839
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v9, v9, v10

    add-int/2addr v9, v1

    int-to-short v9, v9

    aput-short v9, v7, v8

    .line 840
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 841
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v7, v8, :cond_2

    .line 844
    const/4 v2, 0x0

    .line 846
    .restart local v2    # "code2":S
    :cond_1d
    invoke-direct {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getBlackCode()S

    move-result v3

    add-int v7, v2, v3

    int-to-short v2, v7

    .line 847
    const/16 v7, 0x40

    .line 845
    if-ge v3, v7, :cond_1d

    .line 848
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v8, v8, 0x1

    iget-object v9, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v10, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v9, v9, v10

    add-int/2addr v9, v2

    int-to-short v9, v9

    aput-short v9, v7, v8

    .line 849
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 850
    iget-object v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v7, v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-lt v7, v8, :cond_1b

    goto/16 :goto_2

    .line 860
    .end local v2    # "code2":S
    .end local v3    # "code3":S
    :cond_1e
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v7, v7, -0x1

    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    goto/16 :goto_3

    .line 877
    .restart local v5    # "gotEOL":Z
    :cond_1f
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 878
    :goto_14
    if-eqz v1, :cond_20

    .line 882
    const/4 v7, 0x1

    if-ne v1, v7, :cond_21

    .line 883
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 884
    const/4 v5, 0x1

    .line 885
    goto/16 :goto_4

    .line 879
    :cond_20
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 880
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    goto :goto_14

    .line 885
    :cond_21
    const/4 v7, -0x1

    if-ne v1, v7, :cond_5

    .line 886
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    goto/16 :goto_4

    .line 892
    :cond_22
    const/4 v7, 0x0

    goto/16 :goto_5

    .line 907
    .restart local v6    # "i":I
    :cond_23
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 908
    const/4 v7, 0x1

    if-eq v1, v7, :cond_24

    .line 909
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getPos()I

    move-result v7

    const-string v8, "Bad RTC code in CCITTFax stream"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 911
    :cond_24
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 912
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-lez v7, :cond_25

    .line 913
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    .line 914
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 906
    :cond_25
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_6

    .line 925
    .end local v6    # "i":I
    :cond_26
    if-eqz v4, :cond_9

    iget-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfLine:Z

    if-eqz v7, :cond_9

    .line 927
    :cond_27
    const/4 v7, -0x1

    if-ne v1, v7, :cond_28

    .line 928
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    .line 929
    const/4 v7, -0x1

    goto/16 :goto_8

    .line 931
    :cond_28
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 932
    const/16 v7, 0xd

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    .line 933
    shr-int/lit8 v7, v1, 0x1

    const/4 v8, 0x1

    if-ne v7, v8, :cond_27

    .line 934
    const/16 v7, 0xc

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 935
    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-lez v7, :cond_9

    .line 936
    const/4 v7, 0x1

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 937
    and-int/lit8 v7, v1, 0x1

    if-nez v7, :cond_29

    const/4 v7, 0x1

    :goto_15
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->nextLine2D:Z

    goto/16 :goto_7

    :cond_29
    const/4 v7, 0x0

    goto :goto_15

    .line 705
    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_9
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 1117
    const/4 v2, 0x2

    if-ge p1, v2, :cond_0

    move-object v0, v1

    .line 1144
    :goto_0
    return-object v0

    .line 1120
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-nez v0, :cond_1

    move-object v0, v1

    .line 1121
    goto :goto_0

    .line 1123
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "<< "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1124
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-eqz v1, :cond_2

    .line 1125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/K "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1127
    :cond_2
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfLine:Z

    if-eqz v1, :cond_3

    .line 1128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/EndOfLine true "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1130
    :cond_3
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->byteAlign:Z

    if-eqz v1, :cond_4

    .line 1131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/EncodedByteAlign true "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1133
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/Columns "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1134
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->rows:I

    if-eqz v1, :cond_5

    .line 1135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/Rows "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->rows:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1137
    :cond_5
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->endOfBlock:Z

    if-nez v1, :cond_6

    .line 1138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/EndOfBlock false "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1140
    :cond_6
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->black:Z

    if-eqz v1, :cond_7

    .line 1141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/BlackIs1 true "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1143
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ">> /CCITTFaxDecode filter\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1144
    goto/16 :goto_0
.end method

.method getRows()I
    .locals 1

    .prologue
    .line 1167
    iget v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->rows:I

    return v0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 1151
    iget-object v0, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookBits(I)S
    .locals 4
    .param p1, "n"    # I

    .prologue
    const v3, 0xffff

    const/4 v1, -0x1

    .line 1088
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    if-lt v2, p1, :cond_1

    .line 1102
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBuf:I

    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    sub-int/2addr v2, p1

    ushr-int/2addr v1, v2

    rsub-int/lit8 v2, p1, 0x10

    ushr-int v2, v3, v2

    and-int/2addr v1, v2

    int-to-short v1, v1

    :cond_0
    :goto_1
    return v1

    .line 1089
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ne v0, v1, :cond_2

    .line 1090
    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    if-eqz v2, :cond_0

    .line 1097
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBuf:I

    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    sub-int v2, p1, v2

    shl-int/2addr v1, v2

    rsub-int/lit8 v2, p1, 0x10

    ushr-int v2, v3, v2

    and-int/2addr v1, v2

    int-to-short v1, v1

    goto :goto_1

    .line 1099
    :cond_2
    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBuf:I

    shl-int/lit8 v2, v2, 0x8

    add-int/2addr v2, v0

    iput v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBuf:I

    .line 1100
    iget v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    add-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    goto :goto_0
.end method

.method lookChar()I
    .locals 8

    .prologue
    const/16 v3, 0xff

    const/4 v7, 0x1

    const/4 v4, 0x0

    .line 591
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v5, v5, v6

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-lt v5, v6, :cond_0

    .line 592
    const/4 v3, -0x1

    .line 642
    :goto_0
    return v3

    .line 595
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v5, v5, v6

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-lt v5, v6, :cond_1

    .line 597
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getNextRow()I

    .line 598
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    .line 600
    iput v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 601
    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aget-short v5, v5, v7

    iget-object v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aget-short v6, v6, v4

    sub-int/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    .line 602
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    if-nez v5, :cond_1

    .line 603
    iput v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 604
    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    const/4 v6, 0x2

    aget-short v5, v5, v6

    iget-object v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aget-short v6, v6, v7

    sub-int/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    .line 609
    :cond_1
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    const/16 v6, 0x8

    if-lt v5, v6, :cond_5

    .line 610
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_4

    move v2, v3

    .line 611
    .local v2, "ret":I
    :goto_1
    iget v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    add-int/lit8 v3, v3, -0x8

    iput v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    if-nez v3, :cond_2

    .line 612
    iget v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 613
    iget-object v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v3, v3, v4

    iget v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v3, v4, :cond_2

    .line 614
    iget-object v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v4, v4, 0x1

    aget-short v3, v3, v4

    iget-object v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v4, v4, v5

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    .line 641
    :cond_2
    :goto_2
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->black:Z

    if-eqz v3, :cond_3

    xor-int/lit16 v2, v2, 0xff

    .end local v2    # "ret":I
    :cond_3
    iput v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->buf:I

    .line 642
    iget v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->buf:I

    goto :goto_0

    :cond_4
    move v2, v4

    .line 610
    goto :goto_1

    .line 617
    :cond_5
    const/16 v0, 0x8

    .line 618
    .local v0, "bits":I
    const/4 v2, 0x0

    .line 620
    .restart local v2    # "ret":I
    :cond_6
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    if-le v5, v0, :cond_9

    .line 621
    move v1, v0

    .line 622
    .local v1, "i":I
    const/4 v0, 0x0

    .line 623
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_7

    .line 624
    rsub-int/lit8 v5, v1, 0x8

    ushr-int v5, v3, v5

    or-int/2addr v2, v5

    .line 626
    :cond_7
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    sub-int/2addr v5, v1

    iput v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    .line 639
    :cond_8
    :goto_3
    if-lez v0, :cond_2

    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v5, v5, v6

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    .line 619
    if-lt v5, v6, :cond_6

    goto :goto_2

    .line 628
    .end local v1    # "i":I
    :cond_9
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    .line 629
    .restart local v1    # "i":I
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    sub-int/2addr v0, v5

    .line 630
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_a

    .line 631
    rsub-int/lit8 v5, v1, 0x8

    ushr-int v5, v3, v5

    shl-int/2addr v5, v0

    or-int/2addr v2, v5

    .line 633
    :cond_a
    iput v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    .line 634
    iget v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 635
    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v5, v5, v6

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    if-ge v5, v6, :cond_8

    .line 636
    iget-object v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    add-int/lit8 v6, v6, 0x1

    aget-short v5, v5, v6

    iget-object v6, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v7, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    aget-short v6, v6, v7

    sub-int/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->outputBits:I

    goto :goto_3
.end method

.method readRunLine([S)I
    .locals 4
    .param p1, "buf"    # [S

    .prologue
    const/4 v3, 0x0

    const/4 v1, -0x1

    .line 653
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    if-eqz v2, :cond_0

    move v0, v1

    .line 664
    :goto_0
    return v0

    .line 658
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getNextRow()I

    move-result v0

    .line 659
    .local v0, "numberLocs":I
    if-ne v0, v1, :cond_1

    move v0, v1

    .line 660
    goto :goto_0

    .line 661
    :cond_1
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    .line 663
    iget-object v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    invoke-static {v1, v3, p1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public reset()V
    .locals 6

    .prologue
    const/16 v5, 0xc

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 550
    iget-object v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 551
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->eof:Z

    .line 552
    iput v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->row:I

    .line 553
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-gez v1, :cond_3

    move v1, v2

    :goto_0
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->nextLine2D:Z

    .line 554
    iput v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->inputBits:I

    .line 555
    iget-object v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    aput-short v3, v1, v3

    .line 556
    iget-object v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->codingLine:[S

    iget v4, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->columns:I

    int-to-short v4, v4

    aput-short v4, v1, v2

    .line 557
    iput v2, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->a0:I

    .line 558
    const/4 v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->buf:I

    .line 562
    :goto_1
    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v0

    .local v0, "code1":I
    if-eqz v0, :cond_4

    .line 565
    if-ne v0, v2, :cond_0

    .line 566
    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 568
    :cond_0
    iget v1, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->encoding:I

    if-lez v1, :cond_2

    .line 569
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->lookBits(I)S

    move-result v1

    if-nez v1, :cond_1

    move v3, v2

    :cond_1
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/CCITTFaxStream;->nextLine2D:Z

    .line 570
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    .line 572
    :cond_2
    return-void

    .end local v0    # "code1":I
    :cond_3
    move v1, v3

    .line 553
    goto :goto_0

    .line 563
    .restart local v0    # "code1":I
    :cond_4
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/CCITTFaxStream;->eatBits(I)V

    goto :goto_1
.end method
