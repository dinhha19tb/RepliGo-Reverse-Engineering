.class public Lcom/cerience/reader/pdf/DecryptStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "DecryptStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;,
        Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    }
.end annotation


# static fields
.field static final cryptAES:I = 0x1

.field static final cryptRC4:I

.field private static final invSbox:[I

.field private static final rcon:[I

.field private static final sbox:[I


# instance fields
.field private aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

.field private algo:I

.field cryptBuf:[B

.field cryptPtr:I

.field private encrypting:Z

.field private objKey:[B

.field private objKeyLength:I

.field private rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 354
    const/16 v0, 0x100

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 355
    const/16 v2, 0x63

    aput v2, v0, v1

    const/16 v1, 0x7c

    aput v1, v0, v3

    const/16 v1, 0x77

    aput v1, v0, v4

    const/16 v1, 0x7b

    aput v1, v0, v5

    const/16 v1, 0xf2

    aput v1, v0, v6

    const/16 v1, 0x6b

    aput v1, v0, v7

    const/4 v1, 0x6

    const/16 v2, 0x6f

    aput v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0xc5

    aput v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0x30

    aput v2, v0, v1

    const/16 v1, 0x9

    aput v3, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x67

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x2b

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0xfe

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0xd7

    aput v2, v0, v1

    const/16 v1, 0xe

    const/16 v2, 0xab

    aput v2, v0, v1

    const/16 v1, 0xf

    const/16 v2, 0x76

    aput v2, v0, v1

    const/16 v1, 0x10

    .line 356
    const/16 v2, 0xca

    aput v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0x82

    aput v2, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0xc9

    aput v2, v0, v1

    const/16 v1, 0x13

    const/16 v2, 0x7d

    aput v2, v0, v1

    const/16 v1, 0x14

    const/16 v2, 0xfa

    aput v2, v0, v1

    const/16 v1, 0x15

    const/16 v2, 0x59

    aput v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0x47

    aput v2, v0, v1

    const/16 v1, 0x17

    const/16 v2, 0xf0

    aput v2, v0, v1

    const/16 v1, 0x18

    const/16 v2, 0xad

    aput v2, v0, v1

    const/16 v1, 0x19

    const/16 v2, 0xd4

    aput v2, v0, v1

    const/16 v1, 0x1a

    const/16 v2, 0xa2

    aput v2, v0, v1

    const/16 v1, 0x1b

    const/16 v2, 0xaf

    aput v2, v0, v1

    const/16 v1, 0x1c

    const/16 v2, 0x9c

    aput v2, v0, v1

    const/16 v1, 0x1d

    const/16 v2, 0xa4

    aput v2, v0, v1

    const/16 v1, 0x1e

    const/16 v2, 0x72

    aput v2, v0, v1

    const/16 v1, 0x1f

    const/16 v2, 0xc0

    aput v2, v0, v1

    const/16 v1, 0x20

    .line 357
    const/16 v2, 0xb7

    aput v2, v0, v1

    const/16 v1, 0x21

    const/16 v2, 0xfd

    aput v2, v0, v1

    const/16 v1, 0x22

    const/16 v2, 0x93

    aput v2, v0, v1

    const/16 v1, 0x23

    const/16 v2, 0x26

    aput v2, v0, v1

    const/16 v1, 0x24

    const/16 v2, 0x36

    aput v2, v0, v1

    const/16 v1, 0x25

    const/16 v2, 0x3f

    aput v2, v0, v1

    const/16 v1, 0x26

    const/16 v2, 0xf7

    aput v2, v0, v1

    const/16 v1, 0x27

    const/16 v2, 0xcc

    aput v2, v0, v1

    const/16 v1, 0x28

    const/16 v2, 0x34

    aput v2, v0, v1

    const/16 v1, 0x29

    const/16 v2, 0xa5

    aput v2, v0, v1

    const/16 v1, 0x2a

    const/16 v2, 0xe5

    aput v2, v0, v1

    const/16 v1, 0x2b

    const/16 v2, 0xf1

    aput v2, v0, v1

    const/16 v1, 0x2c

    const/16 v2, 0x71

    aput v2, v0, v1

    const/16 v1, 0x2d

    const/16 v2, 0xd8

    aput v2, v0, v1

    const/16 v1, 0x2e

    const/16 v2, 0x31

    aput v2, v0, v1

    const/16 v1, 0x2f

    const/16 v2, 0x15

    aput v2, v0, v1

    const/16 v1, 0x30

    .line 358
    aput v6, v0, v1

    const/16 v1, 0x31

    const/16 v2, 0xc7

    aput v2, v0, v1

    const/16 v1, 0x32

    const/16 v2, 0x23

    aput v2, v0, v1

    const/16 v1, 0x33

    const/16 v2, 0xc3

    aput v2, v0, v1

    const/16 v1, 0x34

    const/16 v2, 0x18

    aput v2, v0, v1

    const/16 v1, 0x35

    const/16 v2, 0x96

    aput v2, v0, v1

    const/16 v1, 0x36

    aput v7, v0, v1

    const/16 v1, 0x37

    const/16 v2, 0x9a

    aput v2, v0, v1

    const/16 v1, 0x38

    const/4 v2, 0x7

    aput v2, v0, v1

    const/16 v1, 0x39

    const/16 v2, 0x12

    aput v2, v0, v1

    const/16 v1, 0x3a

    const/16 v2, 0x80

    aput v2, v0, v1

    const/16 v1, 0x3b

    const/16 v2, 0xe2

    aput v2, v0, v1

    const/16 v1, 0x3c

    const/16 v2, 0xeb

    aput v2, v0, v1

    const/16 v1, 0x3d

    const/16 v2, 0x27

    aput v2, v0, v1

    const/16 v1, 0x3e

    const/16 v2, 0xb2

    aput v2, v0, v1

    const/16 v1, 0x3f

    const/16 v2, 0x75

    aput v2, v0, v1

    const/16 v1, 0x40

    .line 359
    const/16 v2, 0x9

    aput v2, v0, v1

    const/16 v1, 0x41

    const/16 v2, 0x83

    aput v2, v0, v1

    const/16 v1, 0x42

    const/16 v2, 0x2c

    aput v2, v0, v1

    const/16 v1, 0x43

    const/16 v2, 0x1a

    aput v2, v0, v1

    const/16 v1, 0x44

    const/16 v2, 0x1b

    aput v2, v0, v1

    const/16 v1, 0x45

    const/16 v2, 0x6e

    aput v2, v0, v1

    const/16 v1, 0x46

    const/16 v2, 0x5a

    aput v2, v0, v1

    const/16 v1, 0x47

    const/16 v2, 0xa0

    aput v2, v0, v1

    const/16 v1, 0x48

    const/16 v2, 0x52

    aput v2, v0, v1

    const/16 v1, 0x49

    const/16 v2, 0x3b

    aput v2, v0, v1

    const/16 v1, 0x4a

    const/16 v2, 0xd6

    aput v2, v0, v1

    const/16 v1, 0x4b

    const/16 v2, 0xb3

    aput v2, v0, v1

    const/16 v1, 0x4c

    const/16 v2, 0x29

    aput v2, v0, v1

    const/16 v1, 0x4d

    const/16 v2, 0xe3

    aput v2, v0, v1

    const/16 v1, 0x4e

    const/16 v2, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x4f

    const/16 v2, 0x84

    aput v2, v0, v1

    const/16 v1, 0x50

    .line 360
    const/16 v2, 0x53

    aput v2, v0, v1

    const/16 v1, 0x51

    const/16 v2, 0xd1

    aput v2, v0, v1

    const/16 v1, 0x53

    const/16 v2, 0xed

    aput v2, v0, v1

    const/16 v1, 0x54

    const/16 v2, 0x20

    aput v2, v0, v1

    const/16 v1, 0x55

    const/16 v2, 0xfc

    aput v2, v0, v1

    const/16 v1, 0x56

    const/16 v2, 0xb1

    aput v2, v0, v1

    const/16 v1, 0x57

    const/16 v2, 0x5b

    aput v2, v0, v1

    const/16 v1, 0x58

    const/16 v2, 0x6a

    aput v2, v0, v1

    const/16 v1, 0x59

    const/16 v2, 0xcb

    aput v2, v0, v1

    const/16 v1, 0x5a

    const/16 v2, 0xbe

    aput v2, v0, v1

    const/16 v1, 0x5b

    const/16 v2, 0x39

    aput v2, v0, v1

    const/16 v1, 0x5c

    const/16 v2, 0x4a

    aput v2, v0, v1

    const/16 v1, 0x5d

    const/16 v2, 0x4c

    aput v2, v0, v1

    const/16 v1, 0x5e

    const/16 v2, 0x58

    aput v2, v0, v1

    const/16 v1, 0x5f

    const/16 v2, 0xcf

    aput v2, v0, v1

    const/16 v1, 0x60

    .line 361
    const/16 v2, 0xd0

    aput v2, v0, v1

    const/16 v1, 0x61

    const/16 v2, 0xef

    aput v2, v0, v1

    const/16 v1, 0x62

    const/16 v2, 0xaa

    aput v2, v0, v1

    const/16 v1, 0x63

    const/16 v2, 0xfb

    aput v2, v0, v1

    const/16 v1, 0x64

    const/16 v2, 0x43

    aput v2, v0, v1

    const/16 v1, 0x65

    const/16 v2, 0x4d

    aput v2, v0, v1

    const/16 v1, 0x66

    const/16 v2, 0x33

    aput v2, v0, v1

    const/16 v1, 0x67

    const/16 v2, 0x85

    aput v2, v0, v1

    const/16 v1, 0x68

    const/16 v2, 0x45

    aput v2, v0, v1

    const/16 v1, 0x69

    const/16 v2, 0xf9

    aput v2, v0, v1

    const/16 v1, 0x6a

    aput v4, v0, v1

    const/16 v1, 0x6b

    const/16 v2, 0x7f

    aput v2, v0, v1

    const/16 v1, 0x6c

    const/16 v2, 0x50

    aput v2, v0, v1

    const/16 v1, 0x6d

    const/16 v2, 0x3c

    aput v2, v0, v1

    const/16 v1, 0x6e

    const/16 v2, 0x9f

    aput v2, v0, v1

    const/16 v1, 0x6f

    const/16 v2, 0xa8

    aput v2, v0, v1

    const/16 v1, 0x70

    .line 362
    const/16 v2, 0x51

    aput v2, v0, v1

    const/16 v1, 0x71

    const/16 v2, 0xa3

    aput v2, v0, v1

    const/16 v1, 0x72

    const/16 v2, 0x40

    aput v2, v0, v1

    const/16 v1, 0x73

    const/16 v2, 0x8f

    aput v2, v0, v1

    const/16 v1, 0x74

    const/16 v2, 0x92

    aput v2, v0, v1

    const/16 v1, 0x75

    const/16 v2, 0x9d

    aput v2, v0, v1

    const/16 v1, 0x76

    const/16 v2, 0x38

    aput v2, v0, v1

    const/16 v1, 0x77

    const/16 v2, 0xf5

    aput v2, v0, v1

    const/16 v1, 0x78

    const/16 v2, 0xbc

    aput v2, v0, v1

    const/16 v1, 0x79

    const/16 v2, 0xb6

    aput v2, v0, v1

    const/16 v1, 0x7a

    const/16 v2, 0xda

    aput v2, v0, v1

    const/16 v1, 0x7b

    const/16 v2, 0x21

    aput v2, v0, v1

    const/16 v1, 0x7c

    const/16 v2, 0x10

    aput v2, v0, v1

    const/16 v1, 0x7d

    const/16 v2, 0xff

    aput v2, v0, v1

    const/16 v1, 0x7e

    const/16 v2, 0xf3

    aput v2, v0, v1

    const/16 v1, 0x7f

    const/16 v2, 0xd2

    aput v2, v0, v1

    const/16 v1, 0x80

    .line 363
    const/16 v2, 0xcd

    aput v2, v0, v1

    const/16 v1, 0x81

    const/16 v2, 0xc

    aput v2, v0, v1

    const/16 v1, 0x82

    const/16 v2, 0x13

    aput v2, v0, v1

    const/16 v1, 0x83

    const/16 v2, 0xec

    aput v2, v0, v1

    const/16 v1, 0x84

    const/16 v2, 0x5f

    aput v2, v0, v1

    const/16 v1, 0x85

    const/16 v2, 0x97

    aput v2, v0, v1

    const/16 v1, 0x86

    const/16 v2, 0x44

    aput v2, v0, v1

    const/16 v1, 0x87

    const/16 v2, 0x17

    aput v2, v0, v1

    const/16 v1, 0x88

    const/16 v2, 0xc4

    aput v2, v0, v1

    const/16 v1, 0x89

    const/16 v2, 0xa7

    aput v2, v0, v1

    const/16 v1, 0x8a

    const/16 v2, 0x7e

    aput v2, v0, v1

    const/16 v1, 0x8b

    const/16 v2, 0x3d

    aput v2, v0, v1

    const/16 v1, 0x8c

    const/16 v2, 0x64

    aput v2, v0, v1

    const/16 v1, 0x8d

    const/16 v2, 0x5d

    aput v2, v0, v1

    const/16 v1, 0x8e

    const/16 v2, 0x19

    aput v2, v0, v1

    const/16 v1, 0x8f

    const/16 v2, 0x73

    aput v2, v0, v1

    const/16 v1, 0x90

    .line 364
    const/16 v2, 0x60

    aput v2, v0, v1

    const/16 v1, 0x91

    const/16 v2, 0x81

    aput v2, v0, v1

    const/16 v1, 0x92

    const/16 v2, 0x4f

    aput v2, v0, v1

    const/16 v1, 0x93

    const/16 v2, 0xdc

    aput v2, v0, v1

    const/16 v1, 0x94

    const/16 v2, 0x22

    aput v2, v0, v1

    const/16 v1, 0x95

    const/16 v2, 0x2a

    aput v2, v0, v1

    const/16 v1, 0x96

    const/16 v2, 0x90

    aput v2, v0, v1

    const/16 v1, 0x97

    const/16 v2, 0x88

    aput v2, v0, v1

    const/16 v1, 0x98

    const/16 v2, 0x46

    aput v2, v0, v1

    const/16 v1, 0x99

    const/16 v2, 0xee

    aput v2, v0, v1

    const/16 v1, 0x9a

    const/16 v2, 0xb8

    aput v2, v0, v1

    const/16 v1, 0x9b

    const/16 v2, 0x14

    aput v2, v0, v1

    const/16 v1, 0x9c

    const/16 v2, 0xde

    aput v2, v0, v1

    const/16 v1, 0x9d

    const/16 v2, 0x5e

    aput v2, v0, v1

    const/16 v1, 0x9e

    const/16 v2, 0xb

    aput v2, v0, v1

    const/16 v1, 0x9f

    const/16 v2, 0xdb

    aput v2, v0, v1

    const/16 v1, 0xa0

    .line 365
    const/16 v2, 0xe0

    aput v2, v0, v1

    const/16 v1, 0xa1

    const/16 v2, 0x32

    aput v2, v0, v1

    const/16 v1, 0xa2

    const/16 v2, 0x3a

    aput v2, v0, v1

    const/16 v1, 0xa3

    const/16 v2, 0xa

    aput v2, v0, v1

    const/16 v1, 0xa4

    const/16 v2, 0x49

    aput v2, v0, v1

    const/16 v1, 0xa5

    const/4 v2, 0x6

    aput v2, v0, v1

    const/16 v1, 0xa6

    const/16 v2, 0x24

    aput v2, v0, v1

    const/16 v1, 0xa7

    const/16 v2, 0x5c

    aput v2, v0, v1

    const/16 v1, 0xa8

    const/16 v2, 0xc2

    aput v2, v0, v1

    const/16 v1, 0xa9

    const/16 v2, 0xd3

    aput v2, v0, v1

    const/16 v1, 0xaa

    const/16 v2, 0xac

    aput v2, v0, v1

    const/16 v1, 0xab

    const/16 v2, 0x62

    aput v2, v0, v1

    const/16 v1, 0xac

    const/16 v2, 0x91

    aput v2, v0, v1

    const/16 v1, 0xad

    const/16 v2, 0x95

    aput v2, v0, v1

    const/16 v1, 0xae

    const/16 v2, 0xe4

    aput v2, v0, v1

    const/16 v1, 0xaf

    const/16 v2, 0x79

    aput v2, v0, v1

    const/16 v1, 0xb0

    .line 366
    const/16 v2, 0xe7

    aput v2, v0, v1

    const/16 v1, 0xb1

    const/16 v2, 0xc8

    aput v2, v0, v1

    const/16 v1, 0xb2

    const/16 v2, 0x37

    aput v2, v0, v1

    const/16 v1, 0xb3

    const/16 v2, 0x6d

    aput v2, v0, v1

    const/16 v1, 0xb4

    const/16 v2, 0x8d

    aput v2, v0, v1

    const/16 v1, 0xb5

    const/16 v2, 0xd5

    aput v2, v0, v1

    const/16 v1, 0xb6

    const/16 v2, 0x4e

    aput v2, v0, v1

    const/16 v1, 0xb7

    const/16 v2, 0xa9

    aput v2, v0, v1

    const/16 v1, 0xb8

    const/16 v2, 0x6c

    aput v2, v0, v1

    const/16 v1, 0xb9

    const/16 v2, 0x56

    aput v2, v0, v1

    const/16 v1, 0xba

    const/16 v2, 0xf4

    aput v2, v0, v1

    const/16 v1, 0xbb

    const/16 v2, 0xea

    aput v2, v0, v1

    const/16 v1, 0xbc

    const/16 v2, 0x65

    aput v2, v0, v1

    const/16 v1, 0xbd

    const/16 v2, 0x7a

    aput v2, v0, v1

    const/16 v1, 0xbe

    const/16 v2, 0xae

    aput v2, v0, v1

    const/16 v1, 0xbf

    const/16 v2, 0x8

    aput v2, v0, v1

    const/16 v1, 0xc0

    .line 367
    const/16 v2, 0xba

    aput v2, v0, v1

    const/16 v1, 0xc1

    const/16 v2, 0x78

    aput v2, v0, v1

    const/16 v1, 0xc2

    const/16 v2, 0x25

    aput v2, v0, v1

    const/16 v1, 0xc3

    const/16 v2, 0x2e

    aput v2, v0, v1

    const/16 v1, 0xc4

    const/16 v2, 0x1c

    aput v2, v0, v1

    const/16 v1, 0xc5

    const/16 v2, 0xa6

    aput v2, v0, v1

    const/16 v1, 0xc6

    const/16 v2, 0xb4

    aput v2, v0, v1

    const/16 v1, 0xc7

    const/16 v2, 0xc6

    aput v2, v0, v1

    const/16 v1, 0xc8

    const/16 v2, 0xe8

    aput v2, v0, v1

    const/16 v1, 0xc9

    const/16 v2, 0xdd

    aput v2, v0, v1

    const/16 v1, 0xca

    const/16 v2, 0x74

    aput v2, v0, v1

    const/16 v1, 0xcb

    const/16 v2, 0x1f

    aput v2, v0, v1

    const/16 v1, 0xcc

    const/16 v2, 0x4b

    aput v2, v0, v1

    const/16 v1, 0xcd

    const/16 v2, 0xbd

    aput v2, v0, v1

    const/16 v1, 0xce

    const/16 v2, 0x8b

    aput v2, v0, v1

    const/16 v1, 0xcf

    const/16 v2, 0x8a

    aput v2, v0, v1

    const/16 v1, 0xd0

    .line 368
    const/16 v2, 0x70

    aput v2, v0, v1

    const/16 v1, 0xd1

    const/16 v2, 0x3e

    aput v2, v0, v1

    const/16 v1, 0xd2

    const/16 v2, 0xb5

    aput v2, v0, v1

    const/16 v1, 0xd3

    const/16 v2, 0x66

    aput v2, v0, v1

    const/16 v1, 0xd4

    const/16 v2, 0x48

    aput v2, v0, v1

    const/16 v1, 0xd5

    aput v5, v0, v1

    const/16 v1, 0xd6

    const/16 v2, 0xf6

    aput v2, v0, v1

    const/16 v1, 0xd7

    const/16 v2, 0xe

    aput v2, v0, v1

    const/16 v1, 0xd8

    const/16 v2, 0x61

    aput v2, v0, v1

    const/16 v1, 0xd9

    const/16 v2, 0x35

    aput v2, v0, v1

    const/16 v1, 0xda

    const/16 v2, 0x57

    aput v2, v0, v1

    const/16 v1, 0xdb

    const/16 v2, 0xb9

    aput v2, v0, v1

    const/16 v1, 0xdc

    const/16 v2, 0x86

    aput v2, v0, v1

    const/16 v1, 0xdd

    const/16 v2, 0xc1

    aput v2, v0, v1

    const/16 v1, 0xde

    const/16 v2, 0x1d

    aput v2, v0, v1

    const/16 v1, 0xdf

    const/16 v2, 0x9e

    aput v2, v0, v1

    const/16 v1, 0xe0

    .line 369
    const/16 v2, 0xe1

    aput v2, v0, v1

    const/16 v1, 0xe1

    const/16 v2, 0xf8

    aput v2, v0, v1

    const/16 v1, 0xe2

    const/16 v2, 0x98

    aput v2, v0, v1

    const/16 v1, 0xe3

    const/16 v2, 0x11

    aput v2, v0, v1

    const/16 v1, 0xe4

    const/16 v2, 0x69

    aput v2, v0, v1

    const/16 v1, 0xe5

    const/16 v2, 0xd9

    aput v2, v0, v1

    const/16 v1, 0xe6

    const/16 v2, 0x8e

    aput v2, v0, v1

    const/16 v1, 0xe7

    const/16 v2, 0x94

    aput v2, v0, v1

    const/16 v1, 0xe8

    const/16 v2, 0x9b

    aput v2, v0, v1

    const/16 v1, 0xe9

    const/16 v2, 0x1e

    aput v2, v0, v1

    const/16 v1, 0xea

    const/16 v2, 0x87

    aput v2, v0, v1

    const/16 v1, 0xeb

    const/16 v2, 0xe9

    aput v2, v0, v1

    const/16 v1, 0xec

    const/16 v2, 0xce

    aput v2, v0, v1

    const/16 v1, 0xed

    const/16 v2, 0x55

    aput v2, v0, v1

    const/16 v1, 0xee

    const/16 v2, 0x28

    aput v2, v0, v1

    const/16 v1, 0xef

    const/16 v2, 0xdf

    aput v2, v0, v1

    const/16 v1, 0xf0

    .line 370
    const/16 v2, 0x8c

    aput v2, v0, v1

    const/16 v1, 0xf1

    const/16 v2, 0xa1

    aput v2, v0, v1

    const/16 v1, 0xf2

    const/16 v2, 0x89

    aput v2, v0, v1

    const/16 v1, 0xf3

    const/16 v2, 0xd

    aput v2, v0, v1

    const/16 v1, 0xf4

    const/16 v2, 0xbf

    aput v2, v0, v1

    const/16 v1, 0xf5

    const/16 v2, 0xe6

    aput v2, v0, v1

    const/16 v1, 0xf6

    const/16 v2, 0x42

    aput v2, v0, v1

    const/16 v1, 0xf7

    const/16 v2, 0x68

    aput v2, v0, v1

    const/16 v1, 0xf8

    const/16 v2, 0x41

    aput v2, v0, v1

    const/16 v1, 0xf9

    const/16 v2, 0x99

    aput v2, v0, v1

    const/16 v1, 0xfa

    const/16 v2, 0x2d

    aput v2, v0, v1

    const/16 v1, 0xfb

    const/16 v2, 0xf

    aput v2, v0, v1

    const/16 v1, 0xfc

    const/16 v2, 0xb0

    aput v2, v0, v1

    const/16 v1, 0xfd

    const/16 v2, 0x54

    aput v2, v0, v1

    const/16 v1, 0xfe

    const/16 v2, 0xbb

    aput v2, v0, v1

    const/16 v1, 0xff

    const/16 v2, 0x16

    aput v2, v0, v1

    .line 354
    sput-object v0, Lcom/cerience/reader/pdf/DecryptStream;->sbox:[I

    .line 373
    const/16 v0, 0x100

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 374
    const/16 v2, 0x52

    aput v2, v0, v1

    const/16 v1, 0x9

    aput v1, v0, v3

    const/16 v1, 0x6a

    aput v1, v0, v4

    const/16 v1, 0xd5

    aput v1, v0, v5

    const/16 v1, 0x30

    aput v1, v0, v6

    const/16 v1, 0x36

    aput v1, v0, v7

    const/4 v1, 0x6

    const/16 v2, 0xa5

    aput v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x38

    aput v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0xbf

    aput v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0x40

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0xa3

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x9e

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x81

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0xf3

    aput v2, v0, v1

    const/16 v1, 0xe

    const/16 v2, 0xd7

    aput v2, v0, v1

    const/16 v1, 0xf

    const/16 v2, 0xfb

    aput v2, v0, v1

    const/16 v1, 0x10

    .line 375
    const/16 v2, 0x7c

    aput v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0xe3

    aput v2, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0x39

    aput v2, v0, v1

    const/16 v1, 0x13

    const/16 v2, 0x82

    aput v2, v0, v1

    const/16 v1, 0x14

    const/16 v2, 0x9b

    aput v2, v0, v1

    const/16 v1, 0x15

    const/16 v2, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0xff

    aput v2, v0, v1

    const/16 v1, 0x17

    const/16 v2, 0x87

    aput v2, v0, v1

    const/16 v1, 0x18

    const/16 v2, 0x34

    aput v2, v0, v1

    const/16 v1, 0x19

    const/16 v2, 0x8e

    aput v2, v0, v1

    const/16 v1, 0x1a

    const/16 v2, 0x43

    aput v2, v0, v1

    const/16 v1, 0x1b

    const/16 v2, 0x44

    aput v2, v0, v1

    const/16 v1, 0x1c

    const/16 v2, 0xc4

    aput v2, v0, v1

    const/16 v1, 0x1d

    const/16 v2, 0xde

    aput v2, v0, v1

    const/16 v1, 0x1e

    const/16 v2, 0xe9

    aput v2, v0, v1

    const/16 v1, 0x1f

    const/16 v2, 0xcb

    aput v2, v0, v1

    const/16 v1, 0x20

    .line 376
    const/16 v2, 0x54

    aput v2, v0, v1

    const/16 v1, 0x21

    const/16 v2, 0x7b

    aput v2, v0, v1

    const/16 v1, 0x22

    const/16 v2, 0x94

    aput v2, v0, v1

    const/16 v1, 0x23

    const/16 v2, 0x32

    aput v2, v0, v1

    const/16 v1, 0x24

    const/16 v2, 0xa6

    aput v2, v0, v1

    const/16 v1, 0x25

    const/16 v2, 0xc2

    aput v2, v0, v1

    const/16 v1, 0x26

    const/16 v2, 0x23

    aput v2, v0, v1

    const/16 v1, 0x27

    const/16 v2, 0x3d

    aput v2, v0, v1

    const/16 v1, 0x28

    const/16 v2, 0xee

    aput v2, v0, v1

    const/16 v1, 0x29

    const/16 v2, 0x4c

    aput v2, v0, v1

    const/16 v1, 0x2a

    const/16 v2, 0x95

    aput v2, v0, v1

    const/16 v1, 0x2b

    const/16 v2, 0xb

    aput v2, v0, v1

    const/16 v1, 0x2c

    const/16 v2, 0x42

    aput v2, v0, v1

    const/16 v1, 0x2d

    const/16 v2, 0xfa

    aput v2, v0, v1

    const/16 v1, 0x2e

    const/16 v2, 0xc3

    aput v2, v0, v1

    const/16 v1, 0x2f

    const/16 v2, 0x4e

    aput v2, v0, v1

    const/16 v1, 0x30

    .line 377
    const/16 v2, 0x8

    aput v2, v0, v1

    const/16 v1, 0x31

    const/16 v2, 0x2e

    aput v2, v0, v1

    const/16 v1, 0x32

    const/16 v2, 0xa1

    aput v2, v0, v1

    const/16 v1, 0x33

    const/16 v2, 0x66

    aput v2, v0, v1

    const/16 v1, 0x34

    const/16 v2, 0x28

    aput v2, v0, v1

    const/16 v1, 0x35

    const/16 v2, 0xd9

    aput v2, v0, v1

    const/16 v1, 0x36

    const/16 v2, 0x24

    aput v2, v0, v1

    const/16 v1, 0x37

    const/16 v2, 0xb2

    aput v2, v0, v1

    const/16 v1, 0x38

    const/16 v2, 0x76

    aput v2, v0, v1

    const/16 v1, 0x39

    const/16 v2, 0x5b

    aput v2, v0, v1

    const/16 v1, 0x3a

    const/16 v2, 0xa2

    aput v2, v0, v1

    const/16 v1, 0x3b

    const/16 v2, 0x49

    aput v2, v0, v1

    const/16 v1, 0x3c

    const/16 v2, 0x6d

    aput v2, v0, v1

    const/16 v1, 0x3d

    const/16 v2, 0x8b

    aput v2, v0, v1

    const/16 v1, 0x3e

    const/16 v2, 0xd1

    aput v2, v0, v1

    const/16 v1, 0x3f

    const/16 v2, 0x25

    aput v2, v0, v1

    const/16 v1, 0x40

    .line 378
    const/16 v2, 0x72

    aput v2, v0, v1

    const/16 v1, 0x41

    const/16 v2, 0xf8

    aput v2, v0, v1

    const/16 v1, 0x42

    const/16 v2, 0xf6

    aput v2, v0, v1

    const/16 v1, 0x43

    const/16 v2, 0x64

    aput v2, v0, v1

    const/16 v1, 0x44

    const/16 v2, 0x86

    aput v2, v0, v1

    const/16 v1, 0x45

    const/16 v2, 0x68

    aput v2, v0, v1

    const/16 v1, 0x46

    const/16 v2, 0x98

    aput v2, v0, v1

    const/16 v1, 0x47

    const/16 v2, 0x16

    aput v2, v0, v1

    const/16 v1, 0x48

    const/16 v2, 0xd4

    aput v2, v0, v1

    const/16 v1, 0x49

    const/16 v2, 0xa4

    aput v2, v0, v1

    const/16 v1, 0x4a

    const/16 v2, 0x5c

    aput v2, v0, v1

    const/16 v1, 0x4b

    const/16 v2, 0xcc

    aput v2, v0, v1

    const/16 v1, 0x4c

    const/16 v2, 0x5d

    aput v2, v0, v1

    const/16 v1, 0x4d

    const/16 v2, 0x65

    aput v2, v0, v1

    const/16 v1, 0x4e

    const/16 v2, 0xb6

    aput v2, v0, v1

    const/16 v1, 0x4f

    const/16 v2, 0x92

    aput v2, v0, v1

    const/16 v1, 0x50

    .line 379
    const/16 v2, 0x6c

    aput v2, v0, v1

    const/16 v1, 0x51

    const/16 v2, 0x70

    aput v2, v0, v1

    const/16 v1, 0x52

    const/16 v2, 0x48

    aput v2, v0, v1

    const/16 v1, 0x53

    const/16 v2, 0x50

    aput v2, v0, v1

    const/16 v1, 0x54

    const/16 v2, 0xfd

    aput v2, v0, v1

    const/16 v1, 0x55

    const/16 v2, 0xed

    aput v2, v0, v1

    const/16 v1, 0x56

    const/16 v2, 0xb9

    aput v2, v0, v1

    const/16 v1, 0x57

    const/16 v2, 0xda

    aput v2, v0, v1

    const/16 v1, 0x58

    const/16 v2, 0x5e

    aput v2, v0, v1

    const/16 v1, 0x59

    const/16 v2, 0x15

    aput v2, v0, v1

    const/16 v1, 0x5a

    const/16 v2, 0x46

    aput v2, v0, v1

    const/16 v1, 0x5b

    const/16 v2, 0x57

    aput v2, v0, v1

    const/16 v1, 0x5c

    const/16 v2, 0xa7

    aput v2, v0, v1

    const/16 v1, 0x5d

    const/16 v2, 0x8d

    aput v2, v0, v1

    const/16 v1, 0x5e

    const/16 v2, 0x9d

    aput v2, v0, v1

    const/16 v1, 0x5f

    const/16 v2, 0x84

    aput v2, v0, v1

    const/16 v1, 0x60

    .line 380
    const/16 v2, 0x90

    aput v2, v0, v1

    const/16 v1, 0x61

    const/16 v2, 0xd8

    aput v2, v0, v1

    const/16 v1, 0x62

    const/16 v2, 0xab

    aput v2, v0, v1

    const/16 v1, 0x64

    const/16 v2, 0x8c

    aput v2, v0, v1

    const/16 v1, 0x65

    const/16 v2, 0xbc

    aput v2, v0, v1

    const/16 v1, 0x66

    const/16 v2, 0xd3

    aput v2, v0, v1

    const/16 v1, 0x67

    const/16 v2, 0xa

    aput v2, v0, v1

    const/16 v1, 0x68

    const/16 v2, 0xf7

    aput v2, v0, v1

    const/16 v1, 0x69

    const/16 v2, 0xe4

    aput v2, v0, v1

    const/16 v1, 0x6a

    const/16 v2, 0x58

    aput v2, v0, v1

    const/16 v1, 0x6b

    aput v7, v0, v1

    const/16 v1, 0x6c

    const/16 v2, 0xb8

    aput v2, v0, v1

    const/16 v1, 0x6d

    const/16 v2, 0xb3

    aput v2, v0, v1

    const/16 v1, 0x6e

    const/16 v2, 0x45

    aput v2, v0, v1

    const/16 v1, 0x6f

    const/4 v2, 0x6

    aput v2, v0, v1

    const/16 v1, 0x70

    .line 381
    const/16 v2, 0xd0

    aput v2, v0, v1

    const/16 v1, 0x71

    const/16 v2, 0x2c

    aput v2, v0, v1

    const/16 v1, 0x72

    const/16 v2, 0x1e

    aput v2, v0, v1

    const/16 v1, 0x73

    const/16 v2, 0x8f

    aput v2, v0, v1

    const/16 v1, 0x74

    const/16 v2, 0xca

    aput v2, v0, v1

    const/16 v1, 0x75

    const/16 v2, 0x3f

    aput v2, v0, v1

    const/16 v1, 0x76

    const/16 v2, 0xf

    aput v2, v0, v1

    const/16 v1, 0x77

    aput v4, v0, v1

    const/16 v1, 0x78

    const/16 v2, 0xc1

    aput v2, v0, v1

    const/16 v1, 0x79

    const/16 v2, 0xaf

    aput v2, v0, v1

    const/16 v1, 0x7a

    const/16 v2, 0xbd

    aput v2, v0, v1

    const/16 v1, 0x7b

    aput v5, v0, v1

    const/16 v1, 0x7c

    aput v3, v0, v1

    const/16 v1, 0x7d

    const/16 v2, 0x13

    aput v2, v0, v1

    const/16 v1, 0x7e

    const/16 v2, 0x8a

    aput v2, v0, v1

    const/16 v1, 0x7f

    const/16 v2, 0x6b

    aput v2, v0, v1

    const/16 v1, 0x80

    .line 382
    const/16 v2, 0x3a

    aput v2, v0, v1

    const/16 v1, 0x81

    const/16 v2, 0x91

    aput v2, v0, v1

    const/16 v1, 0x82

    const/16 v2, 0x11

    aput v2, v0, v1

    const/16 v1, 0x83

    const/16 v2, 0x41

    aput v2, v0, v1

    const/16 v1, 0x84

    const/16 v2, 0x4f

    aput v2, v0, v1

    const/16 v1, 0x85

    const/16 v2, 0x67

    aput v2, v0, v1

    const/16 v1, 0x86

    const/16 v2, 0xdc

    aput v2, v0, v1

    const/16 v1, 0x87

    const/16 v2, 0xea

    aput v2, v0, v1

    const/16 v1, 0x88

    const/16 v2, 0x97

    aput v2, v0, v1

    const/16 v1, 0x89

    const/16 v2, 0xf2

    aput v2, v0, v1

    const/16 v1, 0x8a

    const/16 v2, 0xcf

    aput v2, v0, v1

    const/16 v1, 0x8b

    const/16 v2, 0xce

    aput v2, v0, v1

    const/16 v1, 0x8c

    const/16 v2, 0xf0

    aput v2, v0, v1

    const/16 v1, 0x8d

    const/16 v2, 0xb4

    aput v2, v0, v1

    const/16 v1, 0x8e

    const/16 v2, 0xe6

    aput v2, v0, v1

    const/16 v1, 0x8f

    const/16 v2, 0x73

    aput v2, v0, v1

    const/16 v1, 0x90

    .line 383
    const/16 v2, 0x96

    aput v2, v0, v1

    const/16 v1, 0x91

    const/16 v2, 0xac

    aput v2, v0, v1

    const/16 v1, 0x92

    const/16 v2, 0x74

    aput v2, v0, v1

    const/16 v1, 0x93

    const/16 v2, 0x22

    aput v2, v0, v1

    const/16 v1, 0x94

    const/16 v2, 0xe7

    aput v2, v0, v1

    const/16 v1, 0x95

    const/16 v2, 0xad

    aput v2, v0, v1

    const/16 v1, 0x96

    const/16 v2, 0x35

    aput v2, v0, v1

    const/16 v1, 0x97

    const/16 v2, 0x85

    aput v2, v0, v1

    const/16 v1, 0x98

    const/16 v2, 0xe2

    aput v2, v0, v1

    const/16 v1, 0x99

    const/16 v2, 0xf9

    aput v2, v0, v1

    const/16 v1, 0x9a

    const/16 v2, 0x37

    aput v2, v0, v1

    const/16 v1, 0x9b

    const/16 v2, 0xe8

    aput v2, v0, v1

    const/16 v1, 0x9c

    const/16 v2, 0x1c

    aput v2, v0, v1

    const/16 v1, 0x9d

    const/16 v2, 0x75

    aput v2, v0, v1

    const/16 v1, 0x9e

    const/16 v2, 0xdf

    aput v2, v0, v1

    const/16 v1, 0x9f

    const/16 v2, 0x6e

    aput v2, v0, v1

    const/16 v1, 0xa0

    .line 384
    const/16 v2, 0x47

    aput v2, v0, v1

    const/16 v1, 0xa1

    const/16 v2, 0xf1

    aput v2, v0, v1

    const/16 v1, 0xa2

    const/16 v2, 0x1a

    aput v2, v0, v1

    const/16 v1, 0xa3

    const/16 v2, 0x71

    aput v2, v0, v1

    const/16 v1, 0xa4

    const/16 v2, 0x1d

    aput v2, v0, v1

    const/16 v1, 0xa5

    const/16 v2, 0x29

    aput v2, v0, v1

    const/16 v1, 0xa6

    const/16 v2, 0xc5

    aput v2, v0, v1

    const/16 v1, 0xa7

    const/16 v2, 0x89

    aput v2, v0, v1

    const/16 v1, 0xa8

    const/16 v2, 0x6f

    aput v2, v0, v1

    const/16 v1, 0xa9

    const/16 v2, 0xb7

    aput v2, v0, v1

    const/16 v1, 0xaa

    const/16 v2, 0x62

    aput v2, v0, v1

    const/16 v1, 0xab

    const/16 v2, 0xe

    aput v2, v0, v1

    const/16 v1, 0xac

    const/16 v2, 0xaa

    aput v2, v0, v1

    const/16 v1, 0xad

    const/16 v2, 0x18

    aput v2, v0, v1

    const/16 v1, 0xae

    const/16 v2, 0xbe

    aput v2, v0, v1

    const/16 v1, 0xaf

    const/16 v2, 0x1b

    aput v2, v0, v1

    const/16 v1, 0xb0

    .line 385
    const/16 v2, 0xfc

    aput v2, v0, v1

    const/16 v1, 0xb1

    const/16 v2, 0x56

    aput v2, v0, v1

    const/16 v1, 0xb2

    const/16 v2, 0x3e

    aput v2, v0, v1

    const/16 v1, 0xb3

    const/16 v2, 0x4b

    aput v2, v0, v1

    const/16 v1, 0xb4

    const/16 v2, 0xc6

    aput v2, v0, v1

    const/16 v1, 0xb5

    const/16 v2, 0xd2

    aput v2, v0, v1

    const/16 v1, 0xb6

    const/16 v2, 0x79

    aput v2, v0, v1

    const/16 v1, 0xb7

    const/16 v2, 0x20

    aput v2, v0, v1

    const/16 v1, 0xb8

    const/16 v2, 0x9a

    aput v2, v0, v1

    const/16 v1, 0xb9

    const/16 v2, 0xdb

    aput v2, v0, v1

    const/16 v1, 0xba

    const/16 v2, 0xc0

    aput v2, v0, v1

    const/16 v1, 0xbb

    const/16 v2, 0xfe

    aput v2, v0, v1

    const/16 v1, 0xbc

    const/16 v2, 0x78

    aput v2, v0, v1

    const/16 v1, 0xbd

    const/16 v2, 0xcd

    aput v2, v0, v1

    const/16 v1, 0xbe

    const/16 v2, 0x5a

    aput v2, v0, v1

    const/16 v1, 0xbf

    const/16 v2, 0xf4

    aput v2, v0, v1

    const/16 v1, 0xc0

    .line 386
    const/16 v2, 0x1f

    aput v2, v0, v1

    const/16 v1, 0xc1

    const/16 v2, 0xdd

    aput v2, v0, v1

    const/16 v1, 0xc2

    const/16 v2, 0xa8

    aput v2, v0, v1

    const/16 v1, 0xc3

    const/16 v2, 0x33

    aput v2, v0, v1

    const/16 v1, 0xc4

    const/16 v2, 0x88

    aput v2, v0, v1

    const/16 v1, 0xc5

    const/4 v2, 0x7

    aput v2, v0, v1

    const/16 v1, 0xc6

    const/16 v2, 0xc7

    aput v2, v0, v1

    const/16 v1, 0xc7

    const/16 v2, 0x31

    aput v2, v0, v1

    const/16 v1, 0xc8

    const/16 v2, 0xb1

    aput v2, v0, v1

    const/16 v1, 0xc9

    const/16 v2, 0x12

    aput v2, v0, v1

    const/16 v1, 0xca

    const/16 v2, 0x10

    aput v2, v0, v1

    const/16 v1, 0xcb

    const/16 v2, 0x59

    aput v2, v0, v1

    const/16 v1, 0xcc

    const/16 v2, 0x27

    aput v2, v0, v1

    const/16 v1, 0xcd

    const/16 v2, 0x80

    aput v2, v0, v1

    const/16 v1, 0xce

    const/16 v2, 0xec

    aput v2, v0, v1

    const/16 v1, 0xcf

    const/16 v2, 0x5f

    aput v2, v0, v1

    const/16 v1, 0xd0

    .line 387
    const/16 v2, 0x60

    aput v2, v0, v1

    const/16 v1, 0xd1

    const/16 v2, 0x51

    aput v2, v0, v1

    const/16 v1, 0xd2

    const/16 v2, 0x7f

    aput v2, v0, v1

    const/16 v1, 0xd3

    const/16 v2, 0xa9

    aput v2, v0, v1

    const/16 v1, 0xd4

    const/16 v2, 0x19

    aput v2, v0, v1

    const/16 v1, 0xd5

    const/16 v2, 0xb5

    aput v2, v0, v1

    const/16 v1, 0xd6

    const/16 v2, 0x4a

    aput v2, v0, v1

    const/16 v1, 0xd7

    const/16 v2, 0xd

    aput v2, v0, v1

    const/16 v1, 0xd8

    const/16 v2, 0x2d

    aput v2, v0, v1

    const/16 v1, 0xd9

    const/16 v2, 0xe5

    aput v2, v0, v1

    const/16 v1, 0xda

    const/16 v2, 0x7a

    aput v2, v0, v1

    const/16 v1, 0xdb

    const/16 v2, 0x9f

    aput v2, v0, v1

    const/16 v1, 0xdc

    const/16 v2, 0x93

    aput v2, v0, v1

    const/16 v1, 0xdd

    const/16 v2, 0xc9

    aput v2, v0, v1

    const/16 v1, 0xde

    const/16 v2, 0x9c

    aput v2, v0, v1

    const/16 v1, 0xdf

    const/16 v2, 0xef

    aput v2, v0, v1

    const/16 v1, 0xe0

    .line 388
    const/16 v2, 0xa0

    aput v2, v0, v1

    const/16 v1, 0xe1

    const/16 v2, 0xe0

    aput v2, v0, v1

    const/16 v1, 0xe2

    const/16 v2, 0x3b

    aput v2, v0, v1

    const/16 v1, 0xe3

    const/16 v2, 0x4d

    aput v2, v0, v1

    const/16 v1, 0xe4

    const/16 v2, 0xae

    aput v2, v0, v1

    const/16 v1, 0xe5

    const/16 v2, 0x2a

    aput v2, v0, v1

    const/16 v1, 0xe6

    const/16 v2, 0xf5

    aput v2, v0, v1

    const/16 v1, 0xe7

    const/16 v2, 0xb0

    aput v2, v0, v1

    const/16 v1, 0xe8

    const/16 v2, 0xc8

    aput v2, v0, v1

    const/16 v1, 0xe9

    const/16 v2, 0xeb

    aput v2, v0, v1

    const/16 v1, 0xea

    const/16 v2, 0xbb

    aput v2, v0, v1

    const/16 v1, 0xeb

    const/16 v2, 0x3c

    aput v2, v0, v1

    const/16 v1, 0xec

    const/16 v2, 0x83

    aput v2, v0, v1

    const/16 v1, 0xed

    const/16 v2, 0x53

    aput v2, v0, v1

    const/16 v1, 0xee

    const/16 v2, 0x99

    aput v2, v0, v1

    const/16 v1, 0xef

    const/16 v2, 0x61

    aput v2, v0, v1

    const/16 v1, 0xf0

    .line 389
    const/16 v2, 0x17

    aput v2, v0, v1

    const/16 v1, 0xf1

    const/16 v2, 0x2b

    aput v2, v0, v1

    const/16 v1, 0xf2

    aput v6, v0, v1

    const/16 v1, 0xf3

    const/16 v2, 0x7e

    aput v2, v0, v1

    const/16 v1, 0xf4

    const/16 v2, 0xba

    aput v2, v0, v1

    const/16 v1, 0xf5

    const/16 v2, 0x77

    aput v2, v0, v1

    const/16 v1, 0xf6

    const/16 v2, 0xd6

    aput v2, v0, v1

    const/16 v1, 0xf7

    const/16 v2, 0x26

    aput v2, v0, v1

    const/16 v1, 0xf8

    const/16 v2, 0xe1

    aput v2, v0, v1

    const/16 v1, 0xf9

    const/16 v2, 0x69

    aput v2, v0, v1

    const/16 v1, 0xfa

    const/16 v2, 0x14

    aput v2, v0, v1

    const/16 v1, 0xfb

    const/16 v2, 0x63

    aput v2, v0, v1

    const/16 v1, 0xfc

    const/16 v2, 0x55

    aput v2, v0, v1

    const/16 v1, 0xfd

    const/16 v2, 0x21

    aput v2, v0, v1

    const/16 v1, 0xfe

    const/16 v2, 0xc

    aput v2, v0, v1

    const/16 v1, 0xff

    const/16 v2, 0x7d

    aput v2, v0, v1

    .line 373
    sput-object v0, Lcom/cerience/reader/pdf/DecryptStream;->invSbox:[I

    .line 392
    const/16 v0, 0xb

    new-array v0, v0, [I

    .line 394
    const/high16 v1, 0x1000000

    aput v1, v0, v3

    .line 395
    const/high16 v1, 0x2000000

    aput v1, v0, v4

    .line 396
    const/high16 v1, 0x4000000

    aput v1, v0, v5

    .line 397
    const/high16 v1, 0x8000000

    aput v1, v0, v6

    .line 398
    const/high16 v1, 0x10000000

    aput v1, v0, v7

    const/4 v1, 0x6

    .line 399
    const/high16 v2, 0x20000000

    aput v2, v0, v1

    const/4 v1, 0x7

    .line 400
    const/high16 v2, 0x40000000    # 2.0f

    aput v2, v0, v1

    const/16 v1, 0x8

    .line 401
    const/high16 v2, -0x80000000

    aput v2, v0, v1

    const/16 v1, 0x9

    .line 402
    const/high16 v2, 0x1b000000

    aput v2, v0, v1

    const/16 v1, 0xa

    .line 403
    const/high16 v2, 0x36000000

    aput v2, v0, v1

    .line 392
    sput-object v0, Lcom/cerience/reader/pdf/DecryptStream;->rcon:[I

    .line 404
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;[BIIII)V
    .locals 6
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "fileKey"    # [B
    .param p3, "algoA"    # I
    .param p4, "keyLength"    # I
    .param p5, "objNum"    # I
    .param p6, "objGen"    # I

    .prologue
    const/16 v5, 0x10

    .line 68
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 54
    const/16 v2, 0x19

    new-array v2, v2, [B

    iput-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    .line 72
    iput p3, p0, Lcom/cerience/reader/pdf/DecryptStream;->algo:I

    .line 75
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p4, :cond_1

    .line 78
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    and-int/lit16 v3, p5, 0xff

    int-to-byte v3, v3

    aput-byte v3, v2, p4

    .line 79
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x1

    shr-int/lit8 v4, p5, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 80
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x2

    shr-int/lit8 v4, p5, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 81
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x3

    and-int/lit16 v4, p6, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 82
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x4

    shr-int/lit8 v4, p6, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 83
    iget v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->algo:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 84
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x5

    const/16 v4, 0x73

    aput-byte v4, v2, v3

    .line 85
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x6

    const/16 v4, 0x41

    aput-byte v4, v2, v3

    .line 86
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x7

    const/16 v4, 0x6c

    aput-byte v4, v2, v3

    .line 87
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    add-int/lit8 v3, p4, 0x8

    const/16 v4, 0x54

    aput-byte v4, v2, v3

    .line 88
    add-int/lit8 v1, p4, 0x9

    .line 92
    .local v1, "n":I
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    invoke-static {v2, v1, v3}, Lcom/cerience/reader/pdf/DecryptStream;->md5([BI[B)V

    .line 93
    add-int/lit8 v2, p4, 0x5

    iput v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKeyLength:I

    if-le v2, v5, :cond_0

    .line 94
    iput v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKeyLength:I

    .line 96
    :cond_0
    return-void

    .line 76
    .end local v1    # "n":I
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    aget-byte v3, p2, v0

    aput-byte v3, v2, v0

    .line 75
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 90
    :cond_2
    add-int/lit8 v1, p4, 0x5

    .restart local v1    # "n":I
    goto :goto_1
.end method

.method private static addRoundKey([B[II)V
    .locals 4
    .param p0, "state"    # [B
    .param p1, "w"    # [I
    .param p2, "offset"    # I

    .prologue
    .line 524
    const/4 v0, 0x0

    .local v0, "c":I
    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 530
    return-void

    .line 525
    :cond_0
    aget-byte v1, p0, v0

    add-int v2, p2, v0

    aget v2, p1, v2

    ushr-int/lit8 v2, v2, 0x18

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 526
    add-int/lit8 v1, v0, 0x4

    aget-byte v2, p0, v1

    add-int v3, p2, v0

    aget v3, p1, v3

    ushr-int/lit8 v3, v3, 0x10

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    .line 527
    add-int/lit8 v1, v0, 0x8

    aget-byte v2, p0, v1

    add-int v3, p2, v0

    aget v3, p1, v3

    ushr-int/lit8 v3, v3, 0x8

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    .line 528
    add-int/lit8 v1, v0, 0xc

    aget-byte v2, p0, v1

    add-int v3, p2, v0

    aget v3, p1, v3

    xor-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    .line 524
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static aesDecryptBlock(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;[BZZ)V
    .locals 9
    .param p0, "s"    # Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;
    .param p1, "in"    # [B
    .param p2, "last"    # Z
    .param p3, "encrypting"    # Z

    .prologue
    .line 560
    const/4 v0, 0x0

    .local v0, "c":I
    :goto_0
    const/4 v4, 0x4

    if-lt v0, v4, :cond_3

    .line 568
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v5

    const/16 v6, 0x28

    invoke-static {v4, v5, v6}, Lcom/cerience/reader/pdf/DecryptStream;->addRoundKey([B[II)V

    .line 571
    const/16 v3, 0x9

    .local v3, "round":I
    :goto_1
    const/4 v4, 0x1

    if-ge v3, v4, :cond_4

    .line 579
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->invSubBytes([B)V

    .line 580
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->invShiftRows([B)V

    .line 581
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Lcom/cerience/reader/pdf/DecryptStream;->addRoundKey([B[II)V

    .line 584
    const/4 v0, 0x0

    :goto_2
    const/4 v4, 0x4

    if-lt v0, v4, :cond_5

    .line 592
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    const/16 v4, 0x10

    if-lt v1, v4, :cond_6

    .line 597
    const/4 v4, 0x0

    invoke-static {p0, v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;I)V

    .line 598
    if-eqz p2, :cond_2

    if-nez p3, :cond_2

    .line 599
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    const/16 v5, 0xf

    aget-byte v4, v4, v5

    and-int/lit16 v2, v4, 0xff

    .line 600
    .local v2, "n":I
    const/4 v4, 0x1

    if-lt v2, v4, :cond_0

    const/16 v4, 0x10

    if-le v2, v4, :cond_1

    .line 601
    :cond_0
    const/16 v2, 0x10

    .line 603
    :cond_1
    const/16 v1, 0xf

    :goto_4
    if-ge v1, v2, :cond_7

    .line 606
    invoke-static {p0, v2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;I)V

    .line 608
    .end local v2    # "n":I
    :cond_2
    return-void

    .line 561
    .end local v1    # "i":I
    .end local v3    # "round":I
    :cond_3
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    mul-int/lit8 v5, v0, 0x4

    aget-byte v5, p1, v5

    aput-byte v5, v4, v0

    .line 562
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    add-int/lit8 v5, v0, 0x4

    mul-int/lit8 v6, v0, 0x4

    add-int/lit8 v6, v6, 0x1

    aget-byte v6, p1, v6

    aput-byte v6, v4, v5

    .line 563
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    add-int/lit8 v5, v0, 0x8

    mul-int/lit8 v6, v0, 0x4

    add-int/lit8 v6, v6, 0x2

    aget-byte v6, p1, v6

    aput-byte v6, v4, v5

    .line 564
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    add-int/lit8 v5, v0, 0xc

    mul-int/lit8 v6, v0, 0x4

    add-int/lit8 v6, v6, 0x3

    aget-byte v6, p1, v6

    aput-byte v6, v4, v5

    .line 560
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 572
    .restart local v3    # "round":I
    :cond_4
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->invSubBytes([B)V

    .line 573
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->invShiftRows([B)V

    .line 574
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->invMixColumns([B)V

    .line 575
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v5

    mul-int/lit8 v6, v3, 0x4

    invoke-static {v4, v5, v6}, Lcom/cerience/reader/pdf/DecryptStream;->addRoundKey([B[II)V

    .line 571
    add-int/lit8 v3, v3, -0x1

    goto/16 :goto_1

    .line 585
    :cond_5
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    mul-int/lit8 v5, v0, 0x4

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v6

    aget-byte v6, v6, v0

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v7

    mul-int/lit8 v8, v0, 0x4

    aget-byte v7, v7, v8

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 586
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    mul-int/lit8 v5, v0, 0x4

    add-int/lit8 v5, v5, 0x1

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v6

    add-int/lit8 v7, v0, 0x4

    aget-byte v6, v6, v7

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v7

    mul-int/lit8 v8, v0, 0x4

    add-int/lit8 v8, v8, 0x1

    aget-byte v7, v7, v8

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 587
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    mul-int/lit8 v5, v0, 0x4

    add-int/lit8 v5, v5, 0x2

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v6

    add-int/lit8 v7, v0, 0x8

    aget-byte v6, v6, v7

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v7

    mul-int/lit8 v8, v0, 0x4

    add-int/lit8 v8, v8, 0x2

    aget-byte v7, v7, v8

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 588
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    mul-int/lit8 v5, v0, 0x4

    add-int/lit8 v5, v5, 0x3

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v6

    add-int/lit8 v7, v0, 0xc

    aget-byte v6, v6, v7

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v7

    mul-int/lit8 v8, v0, 0x4

    add-int/lit8 v8, v8, 0x3

    aget-byte v7, v7, v8

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    .line 584
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 593
    .restart local v1    # "i":I
    :cond_6
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    aget-byte v5, p1, v1

    aput-byte v5, v4, v1

    .line 592
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 604
    .restart local v2    # "n":I
    :cond_7
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v4

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v5

    sub-int v6, v1, v2

    aget-byte v5, v5, v6

    aput-byte v5, v4, v1

    .line 603
    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_4
.end method

.method private static aesKeyExpansion(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;[BI)V
    .locals 6
    .param p0, "s"    # Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;
    .param p1, "objKey"    # [B
    .param p2, "objKeyLen"    # I

    .prologue
    .line 539
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v3, 0x4

    if-lt v0, v3, :cond_0

    .line 543
    const/4 v0, 0x4

    :goto_1
    const/16 v3, 0x2c

    if-lt v0, v3, :cond_1

    .line 550
    const/4 v1, 0x1

    .local v1, "round":I
    :goto_2
    const/16 v3, 0x9

    if-le v1, v3, :cond_3

    .line 553
    return-void

    .line 540
    .end local v1    # "round":I
    :cond_0
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v3

    mul-int/lit8 v4, v0, 0x4

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    mul-int/lit8 v5, v0, 0x4

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    add-int/2addr v4, v5

    .line 541
    mul-int/lit8 v5, v0, 0x4

    add-int/lit8 v5, v5, 0x2

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    add-int/2addr v4, v5

    mul-int/lit8 v5, v0, 0x4

    add-int/lit8 v5, v5, 0x3

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v4, v5

    .line 540
    aput v4, v3, v0

    .line 539
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 544
    :cond_1
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v3

    add-int/lit8 v4, v0, -0x1

    aget v2, v3, v4

    .line 545
    .local v2, "temp":I
    and-int/lit8 v3, v0, 0x3

    if-nez v3, :cond_2

    .line 546
    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->rotWord(I)I

    move-result v3

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->subWord(I)I

    move-result v3

    sget-object v4, Lcom/cerience/reader/pdf/DecryptStream;->rcon:[I

    div-int/lit8 v5, v0, 0x4

    aget v4, v4, v5

    xor-int v2, v3, v4

    .line 548
    :cond_2
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v3

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v4

    add-int/lit8 v5, v0, -0x4

    aget v4, v4, v5

    xor-int/2addr v4, v2

    aput v4, v3, v0

    .line 543
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 551
    .end local v2    # "temp":I
    .restart local v1    # "round":I
    :cond_3
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[I

    move-result-object v3

    mul-int/lit8 v4, v1, 0x4

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/DecryptStream;->invMixColumnsW([II)V

    .line 550
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static invMixColumns([B)V
    .locals 8
    .param p0, "state"    # [B

    .prologue
    .line 492
    const/4 v0, 0x0

    .local v0, "c":I
    :goto_0
    const/4 v5, 0x4

    if-lt v0, v5, :cond_0

    .line 502
    return-void

    .line 493
    :cond_0
    aget-byte v1, p0, v0

    .line 494
    .local v1, "s0":B
    add-int/lit8 v5, v0, 0x4

    aget-byte v2, p0, v5

    .line 495
    .local v2, "s1":B
    add-int/lit8 v5, v0, 0x8

    aget-byte v3, p0, v5

    .line 496
    .local v3, "s2":B
    add-int/lit8 v5, v0, 0xc

    aget-byte v4, p0, v5

    .line 497
    .local v4, "s3":B
    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v5

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v6

    xor-int/2addr v5, v6

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v6

    xor-int/2addr v5, v6

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v6

    xor-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p0, v0

    .line 498
    add-int/lit8 v5, v0, 0x4

    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v6

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p0, v5

    .line 499
    add-int/lit8 v5, v0, 0x8

    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v6

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p0, v5

    .line 500
    add-int/lit8 v5, v0, 0xc

    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v6

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v7

    xor-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p0, v5

    .line 492
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static invMixColumnsW([II)V
    .locals 9
    .param p0, "w"    # [I
    .param p1, "offset"    # I

    .prologue
    .line 508
    const/4 v0, 0x0

    .local v0, "c":I
    :goto_0
    const/4 v5, 0x4

    if-lt v0, v5, :cond_0

    .line 519
    return-void

    .line 509
    :cond_0
    add-int v5, p1, v0

    aget v5, p0, v5

    ushr-int/lit8 v5, v5, 0x18

    int-to-byte v1, v5

    .line 510
    .local v1, "s0":B
    add-int v5, p1, v0

    aget v5, p0, v5

    ushr-int/lit8 v5, v5, 0x10

    int-to-byte v2, v5

    .line 511
    .local v2, "s1":B
    add-int v5, p1, v0

    aget v5, p0, v5

    ushr-int/lit8 v5, v5, 0x8

    int-to-byte v3, v5

    .line 512
    .local v3, "s2":B
    add-int v5, p1, v0

    aget v5, p0, v5

    int-to-byte v4, v5

    .line 513
    .local v4, "s3":B
    add-int v5, p1, v0

    .line 514
    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v6

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v7

    xor-int/2addr v6, v7

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v7

    xor-int/2addr v6, v7

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x18

    .line 515
    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v7

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v8

    xor-int/2addr v7, v8

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v8

    xor-int/2addr v7, v8

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v8

    xor-int/2addr v7, v8

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x10

    .line 514
    or-int/2addr v6, v7

    .line 516
    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v7

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v8

    xor-int/2addr v7, v8

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v8

    xor-int/2addr v7, v8

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v8

    xor-int/2addr v7, v8

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    .line 514
    or-int/2addr v6, v7

    .line 517
    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream;->mul0b(B)B

    move-result v7

    invoke-static {v2}, Lcom/cerience/reader/pdf/DecryptStream;->mul0d(B)B

    move-result v8

    xor-int/2addr v7, v8

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream;->mul09(B)B

    move-result v8

    xor-int/2addr v7, v8

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream;->mul0e(B)B

    move-result v8

    xor-int/2addr v7, v8

    and-int/lit16 v7, v7, 0xff

    .line 514
    or-int/2addr v6, v7

    .line 513
    aput v6, p0, v5

    .line 508
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0
.end method

.method private static invShiftRows([B)V
    .locals 7
    .param p0, "state"    # [B

    .prologue
    const/16 v6, 0x8

    const/4 v5, 0x7

    const/4 v4, 0x6

    const/4 v3, 0x5

    const/4 v2, 0x4

    .line 428
    aget-byte v0, p0, v5

    .line 429
    .local v0, "t":B
    aget-byte v1, p0, v4

    aput-byte v1, p0, v5

    .line 430
    aget-byte v1, p0, v3

    aput-byte v1, p0, v4

    .line 431
    aget-byte v1, p0, v2

    aput-byte v1, p0, v3

    .line 432
    aput-byte v0, p0, v2

    .line 434
    aget-byte v0, p0, v6

    .line 435
    const/16 v1, 0xa

    aget-byte v1, p0, v1

    aput-byte v1, p0, v6

    .line 436
    const/16 v1, 0xa

    aput-byte v0, p0, v1

    .line 437
    const/16 v1, 0x9

    aget-byte v0, p0, v1

    .line 438
    const/16 v1, 0x9

    const/16 v2, 0xb

    aget-byte v2, p0, v2

    aput-byte v2, p0, v1

    .line 439
    const/16 v1, 0xb

    aput-byte v0, p0, v1

    .line 441
    const/16 v1, 0xc

    aget-byte v0, p0, v1

    .line 442
    const/16 v1, 0xc

    const/16 v2, 0xd

    aget-byte v2, p0, v2

    aput-byte v2, p0, v1

    .line 443
    const/16 v1, 0xd

    const/16 v2, 0xe

    aget-byte v2, p0, v2

    aput-byte v2, p0, v1

    .line 444
    const/16 v1, 0xe

    const/16 v2, 0xf

    aget-byte v2, p0, v2

    aput-byte v2, p0, v1

    .line 445
    const/16 v1, 0xf

    aput-byte v0, p0, v1

    .line 446
    return-void
.end method

.method private static invSubBytes([B)V
    .locals 3
    .param p0, "state"    # [B

    .prologue
    .line 420
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    .line 423
    return-void

    .line 421
    :cond_0
    sget-object v1, Lcom/cerience/reader/pdf/DecryptStream;->invSbox:[I

    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    aget v1, v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 420
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static md5([BI[B)V
    .locals 21
    .param p0, "msg"    # [B
    .param p1, "msgLen"    # I
    .param p2, "digest"    # [B

    .prologue
    .line 639
    const/16 v5, 0x10

    new-array v0, v5, [I

    move-object/from16 v20, v0

    .line 646
    .local v20, "x":[I
    add-int/lit8 v5, p1, 0x1

    add-int/lit8 v5, v5, 0x8

    add-int/lit8 v5, v5, 0x3f

    div-int/lit8 v19, v5, 0x40

    .line 649
    .local v19, "n64":I
    const v1, 0x67452301

    .line 650
    .local v1, "a":I
    const v2, -0x10325477

    .line 651
    .local v2, "b":I
    const v3, -0x67452302

    .line 652
    .local v3, "c":I
    const v4, 0x10325476

    .line 655
    .local v4, "d":I
    const/16 v18, 0x0

    .line 656
    .local v18, "k":I
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_0
    move/from16 v0, v19

    if-lt v15, v0, :cond_0

    .line 769
    const/4 v5, 0x0

    and-int/lit16 v6, v1, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 770
    const/4 v5, 0x1

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 v6, v1, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 771
    const/4 v5, 0x2

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 v6, v1, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 772
    const/4 v5, 0x3

    shr-int/lit8 v1, v1, 0x8

    and-int/lit16 v6, v1, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 773
    const/4 v5, 0x4

    and-int/lit16 v6, v2, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 774
    const/4 v5, 0x5

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v6, v2, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 775
    const/4 v5, 0x6

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v6, v2, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 776
    const/4 v5, 0x7

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v6, v2, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 777
    const/16 v5, 0x8

    and-int/lit16 v6, v3, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 778
    const/16 v5, 0x9

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v6, v3, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 779
    const/16 v5, 0xa

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v6, v3, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 780
    const/16 v5, 0xb

    shr-int/lit8 v3, v3, 0x8

    and-int/lit16 v6, v3, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 781
    const/16 v5, 0xc

    and-int/lit16 v6, v4, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 782
    const/16 v5, 0xd

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v6, v4, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 783
    const/16 v5, 0xe

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v6, v4, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 784
    const/16 v5, 0xf

    shr-int/lit8 v4, v4, 0x8

    and-int/lit16 v6, v4, 0xff

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    .line 785
    return-void

    .line 659
    :cond_0
    const/16 v16, 0x0

    .local v16, "j":I
    :goto_1
    const/16 v5, 0x10

    move/from16 v0, v16

    if-ge v0, v5, :cond_1

    add-int/lit8 v5, p1, -0x3

    move/from16 v0, v18

    if-lt v0, v5, :cond_3

    .line 665
    :cond_1
    add-int/lit8 v5, v19, -0x1

    if-ne v15, v5, :cond_2

    .line 666
    add-int/lit8 v5, p1, -0x3

    move/from16 v0, v18

    if-ne v0, v5, :cond_4

    .line 667
    const/high16 v5, -0x80000000

    add-int/lit8 v6, v18, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    .line 668
    add-int/lit8 v7, v18, 0x1

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    shl-int/lit8 v6, v6, 0x8

    add-int/2addr v5, v6

    aget-byte v6, p0, v18

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    .line 667
    aput v5, v20, v16

    .line 676
    :goto_2
    add-int/lit8 v16, v16, 0x1

    move/from16 v17, v16

    .line 677
    .end local v16    # "j":I
    .local v17, "j":I
    :goto_3
    const/16 v5, 0x10

    move/from16 v0, v17

    if-lt v0, v5, :cond_7

    .line 680
    const/16 v5, 0xe

    shl-int/lit8 v6, p1, 0x3

    aput v6, v20, v5

    move/from16 v16, v17

    .line 684
    .end local v17    # "j":I
    .restart local v16    # "j":I
    :cond_2
    move v11, v1

    .line 685
    .local v11, "aa":I
    move v12, v2

    .line 686
    .local v12, "bb":I
    move v13, v3

    .line 687
    .local v13, "cc":I
    move v14, v4

    .line 690
    .local v14, "dd":I
    const/4 v5, 0x0

    aget v5, v20, v5

    const/4 v6, 0x7

    const v7, -0x28955b88

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v1

    .line 691
    const/4 v5, 0x1

    aget v8, v20, v5

    const/16 v9, 0xc

    const v10, -0x173848aa

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v4

    .line 692
    const/4 v5, 0x2

    aget v7, v20, v5

    const/16 v8, 0x11

    const v9, 0x242070db

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v3

    .line 693
    const/4 v5, 0x3

    aget v6, v20, v5

    const/16 v7, 0x16

    const v8, -0x3e423112

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v2

    .line 694
    const/4 v5, 0x4

    aget v5, v20, v5

    const/4 v6, 0x7

    const v7, -0xa83f051

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v1

    .line 695
    const/4 v5, 0x5

    aget v8, v20, v5

    const/16 v9, 0xc

    const v10, 0x4787c62a

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v4

    .line 696
    const/4 v5, 0x6

    aget v7, v20, v5

    const/16 v8, 0x11

    const v9, -0x57cfb9ed

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v3

    .line 697
    const/4 v5, 0x7

    aget v6, v20, v5

    const/16 v7, 0x16

    const v8, -0x2b96aff

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v2

    .line 698
    const/16 v5, 0x8

    aget v5, v20, v5

    const/4 v6, 0x7

    const v7, 0x698098d8

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v1

    .line 699
    const/16 v5, 0x9

    aget v8, v20, v5

    const/16 v9, 0xc

    const v10, -0x74bb0851

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v4

    .line 700
    const/16 v5, 0xa

    aget v7, v20, v5

    const/16 v8, 0x11

    const v9, -0xa44f

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v3

    .line 701
    const/16 v5, 0xb

    aget v6, v20, v5

    const/16 v7, 0x16

    const v8, -0x76a32842

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v2

    .line 702
    const/16 v5, 0xc

    aget v5, v20, v5

    const/4 v6, 0x7

    const v7, 0x6b901122

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v1

    .line 703
    const/16 v5, 0xd

    aget v8, v20, v5

    const/16 v9, 0xc

    const v10, -0x2678e6d

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v4

    .line 704
    const/16 v5, 0xe

    aget v7, v20, v5

    const/16 v8, 0x11

    const v9, -0x5986bc72

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v3

    .line 705
    const/16 v5, 0xf

    aget v6, v20, v5

    const/16 v7, 0x16

    const v8, 0x49b40821

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round1(IIIIIII)I

    move-result v2

    .line 708
    const/4 v5, 0x1

    aget v5, v20, v5

    const/4 v6, 0x5

    const v7, -0x9e1da9e

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v1

    .line 709
    const/4 v5, 0x6

    aget v8, v20, v5

    const/16 v9, 0x9

    const v10, -0x3fbf4cc0

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v4

    .line 710
    const/16 v5, 0xb

    aget v7, v20, v5

    const/16 v8, 0xe

    const v9, 0x265e5a51

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v3

    .line 711
    const/4 v5, 0x0

    aget v6, v20, v5

    const/16 v7, 0x14

    const v8, -0x16493856

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v2

    .line 712
    const/4 v5, 0x5

    aget v5, v20, v5

    const/4 v6, 0x5

    const v7, -0x29d0efa3

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v1

    .line 713
    const/16 v5, 0xa

    aget v8, v20, v5

    const/16 v9, 0x9

    const v10, 0x2441453

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v4

    .line 714
    const/16 v5, 0xf

    aget v7, v20, v5

    const/16 v8, 0xe

    const v9, -0x275e197f

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v3

    .line 715
    const/4 v5, 0x4

    aget v6, v20, v5

    const/16 v7, 0x14

    const v8, -0x182c0438

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v2

    .line 716
    const/16 v5, 0x9

    aget v5, v20, v5

    const/4 v6, 0x5

    const v7, 0x21e1cde6

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v1

    .line 717
    const/16 v5, 0xe

    aget v8, v20, v5

    const/16 v9, 0x9

    const v10, -0x3cc8f82a

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v4

    .line 718
    const/4 v5, 0x3

    aget v7, v20, v5

    const/16 v8, 0xe

    const v9, -0xb2af279

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v3

    .line 719
    const/16 v5, 0x8

    aget v6, v20, v5

    const/16 v7, 0x14

    const v8, 0x455a14ed

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v2

    .line 720
    const/16 v5, 0xd

    aget v5, v20, v5

    const/4 v6, 0x5

    const v7, -0x561c16fb

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v1

    .line 721
    const/4 v5, 0x2

    aget v8, v20, v5

    const/16 v9, 0x9

    const v10, -0x3105c08

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v4

    .line 722
    const/4 v5, 0x7

    aget v7, v20, v5

    const/16 v8, 0xe

    const v9, 0x676f02d9

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v3

    .line 723
    const/16 v5, 0xc

    aget v6, v20, v5

    const/16 v7, 0x14

    const v8, -0x72d5b376

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round2(IIIIIII)I

    move-result v2

    .line 726
    const/4 v5, 0x5

    aget v5, v20, v5

    const/4 v6, 0x4

    const v7, -0x5c6be

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v1

    .line 727
    const/16 v5, 0x8

    aget v8, v20, v5

    const/16 v9, 0xb

    const v10, -0x788e097f

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v4

    .line 728
    const/16 v5, 0xb

    aget v7, v20, v5

    const/16 v8, 0x10

    const v9, 0x6d9d6122

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v3

    .line 729
    const/16 v5, 0xe

    aget v6, v20, v5

    const/16 v7, 0x17

    const v8, -0x21ac7f4

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v2

    .line 730
    const/4 v5, 0x1

    aget v5, v20, v5

    const/4 v6, 0x4

    const v7, -0x5b4115bc

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v1

    .line 731
    const/4 v5, 0x4

    aget v8, v20, v5

    const/16 v9, 0xb

    const v10, 0x4bdecfa9    # 2.9204306E7f

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v4

    .line 732
    const/4 v5, 0x7

    aget v7, v20, v5

    const/16 v8, 0x10

    const v9, -0x944b4a0

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v3

    .line 733
    const/16 v5, 0xa

    aget v6, v20, v5

    const/16 v7, 0x17

    const v8, -0x41404390

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v2

    .line 734
    const/16 v5, 0xd

    aget v5, v20, v5

    const/4 v6, 0x4

    const v7, 0x289b7ec6

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v1

    .line 735
    const/4 v5, 0x0

    aget v8, v20, v5

    const/16 v9, 0xb

    const v10, -0x155ed806

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v4

    .line 736
    const/4 v5, 0x3

    aget v7, v20, v5

    const/16 v8, 0x10

    const v9, -0x2b10cf7b

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v3

    .line 737
    const/4 v5, 0x6

    aget v6, v20, v5

    const/16 v7, 0x17

    const v8, 0x4881d05    # 3.2000097E-36f

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v2

    .line 738
    const/16 v5, 0x9

    aget v5, v20, v5

    const/4 v6, 0x4

    const v7, -0x262b2fc7

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v1

    .line 739
    const/16 v5, 0xc

    aget v8, v20, v5

    const/16 v9, 0xb

    const v10, -0x1924661b

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v4

    .line 740
    const/16 v5, 0xf

    aget v7, v20, v5

    const/16 v8, 0x10

    const v9, 0x1fa27cf8

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v3

    .line 741
    const/4 v5, 0x2

    aget v6, v20, v5

    const/16 v7, 0x17

    const v8, -0x3b53a99b

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round3(IIIIIII)I

    move-result v2

    .line 744
    const/4 v5, 0x0

    aget v5, v20, v5

    const/4 v6, 0x6

    const v7, -0xbd6ddbc

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v1

    .line 745
    const/4 v5, 0x7

    aget v8, v20, v5

    const/16 v9, 0xa

    const v10, 0x432aff97

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v4

    .line 746
    const/16 v5, 0xe

    aget v7, v20, v5

    const/16 v8, 0xf

    const v9, -0x546bdc59

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v3

    .line 747
    const/4 v5, 0x5

    aget v6, v20, v5

    const/16 v7, 0x15

    const v8, -0x36c5fc7

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v2

    .line 748
    const/16 v5, 0xc

    aget v5, v20, v5

    const/4 v6, 0x6

    const v7, 0x655b59c3

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v1

    .line 749
    const/4 v5, 0x3

    aget v8, v20, v5

    const/16 v9, 0xa

    const v10, -0x70f3336e

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v4

    .line 750
    const/16 v5, 0xa

    aget v7, v20, v5

    const/16 v8, 0xf

    const v9, -0x100b83

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v3

    .line 751
    const/4 v5, 0x1

    aget v6, v20, v5

    const/16 v7, 0x15

    const v8, -0x7a7ba22f

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v2

    .line 752
    const/16 v5, 0x8

    aget v5, v20, v5

    const/4 v6, 0x6

    const v7, 0x6fa87e4f

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v1

    .line 753
    const/16 v5, 0xf

    aget v8, v20, v5

    const/16 v9, 0xa

    const v10, -0x1d31920

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v4

    .line 754
    const/4 v5, 0x6

    aget v7, v20, v5

    const/16 v8, 0xf

    const v9, -0x5cfebcec

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v3

    .line 755
    const/16 v5, 0xd

    aget v6, v20, v5

    const/16 v7, 0x15

    const v8, 0x4e0811a1    # 5.707142E8f

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v2

    .line 756
    const/4 v5, 0x4

    aget v5, v20, v5

    const/4 v6, 0x6

    const v7, -0x8ac817e

    invoke-static/range {v1 .. v7}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v1

    .line 757
    const/16 v5, 0xb

    aget v8, v20, v5

    const/16 v9, 0xa

    const v10, -0x42c50dcb

    move v5, v1

    move v6, v2

    move v7, v3

    invoke-static/range {v4 .. v10}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v4

    .line 758
    const/4 v5, 0x2

    aget v7, v20, v5

    const/16 v8, 0xf

    const v9, 0x2ad7d2bb

    move v5, v1

    move v6, v2

    invoke-static/range {v3 .. v9}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v3

    .line 759
    const/16 v5, 0x9

    aget v6, v20, v5

    const/16 v7, 0x15

    const v8, -0x14792c6f

    move v5, v1

    invoke-static/range {v2 .. v8}, Lcom/cerience/reader/pdf/DecryptStream;->md5Round4(IIIIIII)I

    move-result v2

    .line 762
    add-int/2addr v1, v11

    .line 763
    add-int/2addr v2, v12

    .line 764
    add-int/2addr v3, v13

    .line 765
    add-int/2addr v4, v14

    .line 656
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_0

    .line 660
    .end local v11    # "aa":I
    .end local v12    # "bb":I
    .end local v13    # "cc":I
    .end local v14    # "dd":I
    :cond_3
    add-int/lit8 v5, v18, 0x3

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    .line 661
    add-int/lit8 v6, v18, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    shl-int/lit8 v5, v5, 0x8

    .line 662
    add-int/lit8 v6, v18, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    shl-int/lit8 v5, v5, 0x8

    .line 663
    aget-byte v6, p0, v18

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    .line 660
    aput v5, v20, v16

    .line 659
    add-int/lit8 v16, v16, 0x1

    add-int/lit8 v18, v18, 0x4

    goto/16 :goto_1

    .line 669
    :cond_4
    add-int/lit8 v5, p1, -0x2

    move/from16 v0, v18

    if-ne v0, v5, :cond_5

    .line 670
    const/high16 v5, 0x800000

    add-int/lit8 v6, v18, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/2addr v5, v6

    aget-byte v6, p0, v18

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    aput v5, v20, v16

    goto/16 :goto_2

    .line 671
    :cond_5
    add-int/lit8 v5, p1, -0x1

    move/from16 v0, v18

    if-ne v0, v5, :cond_6

    .line 672
    const v5, 0x8000

    aget-byte v6, p0, v18

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    aput v5, v20, v16

    goto/16 :goto_2

    .line 674
    :cond_6
    const/16 v5, 0x80

    aput v5, v20, v16

    goto/16 :goto_2

    .line 678
    .end local v16    # "j":I
    .restart local v17    # "j":I
    :cond_7
    add-int/lit8 v16, v17, 0x1

    .end local v17    # "j":I
    .restart local v16    # "j":I
    const/4 v5, 0x0

    aput v5, v20, v17

    move/from16 v17, v16

    .end local v16    # "j":I
    .restart local v17    # "j":I
    goto/16 :goto_3
.end method

.method private static md5Round1(IIIIIII)I
    .locals 2
    .param p0, "a"    # I
    .param p1, "b"    # I
    .param p2, "c"    # I
    .param p3, "d"    # I
    .param p4, "Xk"    # I
    .param p5, "s"    # I
    .param p6, "Ti"    # I

    .prologue
    .line 620
    and-int v0, p1, p2

    xor-int/lit8 v1, p1, -0x1

    and-int/2addr v1, p3

    or-int/2addr v0, v1

    add-int/2addr v0, p0

    add-int/2addr v0, p4

    add-int/2addr v0, p6

    invoke-static {v0, p5}, Lcom/cerience/reader/pdf/DecryptStream;->rotateLeft(II)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method private static md5Round2(IIIIIII)I
    .locals 2
    .param p0, "a"    # I
    .param p1, "b"    # I
    .param p2, "c"    # I
    .param p3, "d"    # I
    .param p4, "Xk"    # I
    .param p5, "s"    # I
    .param p6, "Ti"    # I

    .prologue
    .line 625
    and-int v0, p1, p3

    xor-int/lit8 v1, p3, -0x1

    and-int/2addr v1, p2

    or-int/2addr v0, v1

    add-int/2addr v0, p0

    add-int/2addr v0, p4

    add-int/2addr v0, p6

    invoke-static {v0, p5}, Lcom/cerience/reader/pdf/DecryptStream;->rotateLeft(II)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method private static md5Round3(IIIIIII)I
    .locals 1
    .param p0, "a"    # I
    .param p1, "b"    # I
    .param p2, "c"    # I
    .param p3, "d"    # I
    .param p4, "Xk"    # I
    .param p5, "s"    # I
    .param p6, "Ti"    # I

    .prologue
    .line 630
    xor-int v0, p1, p2

    xor-int/2addr v0, p3

    add-int/2addr v0, p0

    add-int/2addr v0, p4

    add-int/2addr v0, p6

    invoke-static {v0, p5}, Lcom/cerience/reader/pdf/DecryptStream;->rotateLeft(II)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method private static md5Round4(IIIIIII)I
    .locals 1
    .param p0, "a"    # I
    .param p1, "b"    # I
    .param p2, "c"    # I
    .param p3, "d"    # I
    .param p4, "Xk"    # I
    .param p5, "s"    # I
    .param p6, "Ti"    # I

    .prologue
    .line 635
    xor-int/lit8 v0, p3, -0x1

    or-int/2addr v0, p1

    xor-int/2addr v0, p2

    add-int/2addr v0, p0

    add-int/2addr v0, p4

    add-int/2addr v0, p6

    invoke-static {v0, p5}, Lcom/cerience/reader/pdf/DecryptStream;->rotateLeft(II)I

    move-result v0

    add-int/2addr v0, p1

    return v0
.end method

.method private static mul09(B)B
    .locals 4
    .param p0, "s"    # B

    .prologue
    .line 452
    and-int/lit16 v3, p0, 0x80

    if-eqz v3, :cond_0

    shl-int/lit8 v3, p0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_0
    int-to-byte v0, v3

    .line 453
    .local v0, "s2":B
    and-int/lit16 v3, v0, 0x80

    if-eqz v3, :cond_1

    shl-int/lit8 v3, v0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_1
    int-to-byte v1, v3

    .line 454
    .local v1, "s4":B
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_2

    shl-int/lit8 v3, v1, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_2
    int-to-byte v2, v3

    .line 455
    .local v2, "s8":B
    xor-int v3, p0, v2

    int-to-byte v3, v3

    return v3

    .line 452
    .end local v0    # "s2":B
    .end local v1    # "s4":B
    .end local v2    # "s8":B
    :cond_0
    shl-int/lit8 v3, p0, 0x1

    goto :goto_0

    .line 453
    .restart local v0    # "s2":B
    :cond_1
    shl-int/lit8 v3, v0, 0x1

    goto :goto_1

    .line 454
    .restart local v1    # "s4":B
    :cond_2
    shl-int/lit8 v3, v1, 0x1

    goto :goto_2
.end method

.method private static mul0b(B)B
    .locals 4
    .param p0, "s"    # B

    .prologue
    .line 462
    and-int/lit16 v3, p0, 0x80

    if-eqz v3, :cond_0

    shl-int/lit8 v3, p0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_0
    int-to-byte v0, v3

    .line 463
    .local v0, "s2":B
    and-int/lit16 v3, v0, 0x80

    if-eqz v3, :cond_1

    shl-int/lit8 v3, v0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_1
    int-to-byte v1, v3

    .line 464
    .local v1, "s4":B
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_2

    shl-int/lit8 v3, v1, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_2
    int-to-byte v2, v3

    .line 465
    .local v2, "s8":B
    xor-int v3, p0, v0

    xor-int/2addr v3, v2

    int-to-byte v3, v3

    return v3

    .line 462
    .end local v0    # "s2":B
    .end local v1    # "s4":B
    .end local v2    # "s8":B
    :cond_0
    shl-int/lit8 v3, p0, 0x1

    goto :goto_0

    .line 463
    .restart local v0    # "s2":B
    :cond_1
    shl-int/lit8 v3, v0, 0x1

    goto :goto_1

    .line 464
    .restart local v1    # "s4":B
    :cond_2
    shl-int/lit8 v3, v1, 0x1

    goto :goto_2
.end method

.method private static mul0d(B)B
    .locals 4
    .param p0, "s"    # B

    .prologue
    .line 472
    and-int/lit16 v3, p0, 0x80

    if-eqz v3, :cond_0

    shl-int/lit8 v3, p0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_0
    int-to-byte v0, v3

    .line 473
    .local v0, "s2":B
    and-int/lit16 v3, v0, 0x80

    if-eqz v3, :cond_1

    shl-int/lit8 v3, v0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_1
    int-to-byte v1, v3

    .line 474
    .local v1, "s4":B
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_2

    shl-int/lit8 v3, v1, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_2
    int-to-byte v2, v3

    .line 475
    .local v2, "s8":B
    xor-int v3, p0, v1

    xor-int/2addr v3, v2

    int-to-byte v3, v3

    return v3

    .line 472
    .end local v0    # "s2":B
    .end local v1    # "s4":B
    .end local v2    # "s8":B
    :cond_0
    shl-int/lit8 v3, p0, 0x1

    goto :goto_0

    .line 473
    .restart local v0    # "s2":B
    :cond_1
    shl-int/lit8 v3, v0, 0x1

    goto :goto_1

    .line 474
    .restart local v1    # "s4":B
    :cond_2
    shl-int/lit8 v3, v1, 0x1

    goto :goto_2
.end method

.method private static mul0e(B)B
    .locals 4
    .param p0, "s"    # B

    .prologue
    .line 482
    and-int/lit16 v3, p0, 0x80

    if-eqz v3, :cond_0

    shl-int/lit8 v3, p0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_0
    int-to-byte v0, v3

    .line 483
    .local v0, "s2":B
    and-int/lit16 v3, v0, 0x80

    if-eqz v3, :cond_1

    shl-int/lit8 v3, v0, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_1
    int-to-byte v1, v3

    .line 484
    .local v1, "s4":B
    and-int/lit16 v3, v1, 0x80

    if-eqz v3, :cond_2

    shl-int/lit8 v3, v1, 0x1

    xor-int/lit8 v3, v3, 0x1b

    :goto_2
    int-to-byte v2, v3

    .line 485
    .local v2, "s8":B
    xor-int v3, v0, v1

    xor-int/2addr v3, v2

    int-to-byte v3, v3

    return v3

    .line 482
    .end local v0    # "s2":B
    .end local v1    # "s4":B
    .end local v2    # "s8":B
    :cond_0
    shl-int/lit8 v3, p0, 0x1

    goto :goto_0

    .line 483
    .restart local v0    # "s2":B
    :cond_1
    shl-int/lit8 v3, v0, 0x1

    goto :goto_1

    .line 484
    .restart local v1    # "s4":B
    :cond_2
    shl-int/lit8 v3, v1, 0x1

    goto :goto_2
.end method

.method static rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B
    .locals 6
    .param p0, "state"    # Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;
    .param p1, "c"    # B

    .prologue
    .line 341
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    rem-int/lit16 v2, v4, 0x100

    invoke-static {p0, v2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    .line 342
    .local v2, "x1":I
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v5

    aget v4, v4, v5

    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v5

    add-int/2addr v4, v5

    rem-int/lit16 v3, v4, 0x100

    invoke-static {p0, v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    .line 343
    .local v3, "y1":I
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aget v0, v4, v2

    .line 344
    .local v0, "tx":I
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aget v1, v4, v3

    .line 345
    .local v1, "ty":I
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aput v1, v4, v2

    .line 346
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aput v0, v4, v3

    .line 347
    invoke-static {p0}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    add-int v5, v0, v1

    rem-int/lit16 v5, v5, 0x100

    aget v4, v4, v5

    xor-int/2addr v4, p1

    int-to-byte v4, v4

    return v4
.end method

.method static rc4InitKey([BILcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)V
    .locals 7
    .param p0, "key"    # [B
    .param p1, "keyLen"    # I
    .param p2, "state"    # Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    .prologue
    const/16 v6, 0x100

    .line 324
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v6, :cond_0

    .line 327
    const/4 v2, 0x0

    .local v2, "index2":I
    move v1, v2

    .line 328
    .local v1, "index1":I
    const/4 v0, 0x0

    :goto_1
    if-lt v0, v6, :cond_1

    .line 335
    const/4 v4, 0x0

    invoke-static {p2, v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    invoke-static {p2, v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    .line 336
    return-void

    .line 325
    .end local v1    # "index1":I
    .end local v2    # "index2":I
    :cond_0
    invoke-static {p2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aput v0, v4, v0

    .line 324
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 329
    .restart local v1    # "index1":I
    .restart local v2    # "index2":I
    :cond_1
    aget-byte v4, p0, v1

    invoke-static {p2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v5

    aget v5, v5, v0

    add-int/2addr v4, v5

    add-int/2addr v4, v2

    and-int/lit16 v2, v4, 0xff

    .line 330
    invoke-static {p2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aget v3, v4, v0

    .line 331
    .local v3, "t":I
    invoke-static {p2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    invoke-static {p2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v5

    aget v5, v5, v2

    aput v5, v4, v0

    .line 332
    invoke-static {p2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v4

    aput v3, v4, v2

    .line 333
    add-int/lit8 v4, v1, 0x1

    rem-int v1, v4, p1

    .line 328
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private static rotWord(I)I
    .locals 2
    .param p0, "x"    # I

    .prologue
    .line 414
    shl-int/lit8 v0, p0, 0x8

    and-int/lit8 v0, v0, -0x1

    ushr-int/lit8 v1, p0, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method private static rotateLeft(II)I
    .locals 2
    .param p0, "x"    # I
    .param p1, "r"    # I

    .prologue
    .line 615
    shl-int v0, p0, p1

    rsub-int/lit8 v1, p1, 0x20

    ushr-int v1, p0, v1

    or-int/2addr v0, v1

    return v0
.end method

.method private static subWord(I)I
    .locals 3
    .param p0, "x"    # I

    .prologue
    .line 407
    sget-object v0, Lcom/cerience/reader/pdf/DecryptStream;->sbox:[I

    ushr-int/lit8 v1, p0, 0x18

    aget v0, v0, v1

    shl-int/lit8 v0, v0, 0x18

    .line 408
    sget-object v1, Lcom/cerience/reader/pdf/DecryptStream;->sbox:[I

    ushr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    aget v1, v1, v2

    shl-int/lit8 v1, v1, 0x10

    .line 407
    or-int/2addr v0, v1

    .line 409
    sget-object v1, Lcom/cerience/reader/pdf/DecryptStream;->sbox:[I

    ushr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    aget v1, v1, v2

    shl-int/lit8 v1, v1, 0x8

    .line 407
    or-int/2addr v0, v1

    .line 410
    sget-object v1, Lcom/cerience/reader/pdf/DecryptStream;->sbox:[I

    and-int/lit16 v2, p0, 0xff

    aget v1, v1, v2

    .line 407
    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public bridge synthetic close()V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->close()V

    return-void
.end method

.method encryptAes()[B
    .locals 13

    .prologue
    .line 273
    const/4 v7, 0x0

    .line 276
    .local v7, "result":[B
    const/16 v9, 0x10

    :try_start_0
    new-array v5, v9, [B

    .line 277
    .local v5, "objKeyCopy":[B
    iget-object v9, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x10

    invoke-static {v9, v10, v5, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 278
    new-instance v8, Ljavax/crypto/spec/SecretKeySpec;

    const-string v9, "AES"

    invoke-direct {v8, v5, v9}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 279
    .local v8, "skeySpec":Ljavax/crypto/spec/SecretKeySpec;
    const-string v9, "AES/CBC/PKCS5Padding"

    invoke-static {v9}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 280
    .local v1, "cipher":Ljavax/crypto/Cipher;
    const/4 v9, 0x1

    invoke-virtual {v1, v9, v8}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 282
    iget-object v9, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 283
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    const/16 v9, 0x400

    invoke-direct {v6, v9}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 285
    .local v6, "os":Ljava/io/ByteArrayOutputStream;
    :goto_0
    iget-object v9, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "ch":I
    const/4 v9, -0x1

    if-ne v0, v9, :cond_0

    .line 288
    iget-object v9, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 289
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 295
    .local v2, "clear":[B
    invoke-virtual {v1}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object v4

    .line 296
    .local v4, "iv":[B
    array-length v9, v4

    array-length v10, v2

    add-int/2addr v9, v10

    new-array v3, v9, [B

    .line 297
    .local v3, "input":[B
    const/4 v9, 0x0

    const/4 v10, 0x0

    array-length v11, v4

    invoke-static {v4, v9, v3, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 298
    const/4 v9, 0x0

    array-length v10, v4

    array-length v11, v2

    invoke-static {v2, v9, v3, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 300
    invoke-virtual {v1, v3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v7

    .line 304
    .end local v0    # "ch":I
    .end local v1    # "cipher":Ljavax/crypto/Cipher;
    .end local v2    # "clear":[B
    .end local v3    # "input":[B
    .end local v4    # "iv":[B
    .end local v5    # "objKeyCopy":[B
    .end local v6    # "os":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "skeySpec":Ljavax/crypto/spec/SecretKeySpec;
    :goto_1
    return-object v7

    .line 286
    .restart local v0    # "ch":I
    .restart local v1    # "cipher":Ljavax/crypto/Cipher;
    .restart local v5    # "objKeyCopy":[B
    .restart local v6    # "os":Ljava/io/ByteArrayOutputStream;
    .restart local v8    # "skeySpec":Ljavax/crypto/spec/SecretKeySpec;
    :cond_0
    int-to-byte v9, v0

    invoke-virtual {v6, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 301
    .end local v0    # "ch":I
    .end local v1    # "cipher":Ljavax/crypto/Cipher;
    .end local v5    # "objKeyCopy":[B
    .end local v6    # "os":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "skeySpec":Ljavax/crypto/spec/SecretKeySpec;
    :catch_0
    move-exception v9

    goto :goto_1
.end method

.method getChar()I
    .locals 7

    .prologue
    const/16 v6, 0x10

    const/4 v3, -0x1

    .line 127
    new-array v2, v6, [B

    .line 130
    .local v2, "in":[B
    const/4 v0, -0x1

    .line 131
    .local v0, "c":I
    iget v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->algo:I

    packed-switch v4, :pswitch_data_0

    :goto_0
    move v3, v0

    .line 168
    :cond_0
    return v3

    .line 133
    :pswitch_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v4

    if-ne v4, v3, :cond_1

    .line 134
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 135
    if-eq v0, v3, :cond_1

    .line 136
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    iget-object v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    int-to-byte v6, v0

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/DecryptStream;->rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    .line 139
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v0

    .line 140
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v4, v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    goto :goto_0

    .line 143
    :pswitch_1
    iget-boolean v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    if-eqz v4, :cond_5

    .line 144
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    if-nez v3, :cond_2

    .line 145
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DecryptStream;->encryptAes()[B

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    .line 146
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    if-eqz v3, :cond_3

    iget v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptPtr:I

    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    array-length v4, v4

    if-lt v3, v4, :cond_4

    .line 147
    :cond_3
    const/4 v0, -0x1

    goto :goto_0

    .line 149
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptPtr:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptPtr:I

    aget-byte v0, v3, v4

    .line 150
    goto :goto_0

    .line 151
    :cond_5
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I

    move-result v4

    if-ne v4, v6, :cond_6

    .line 152
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v6, :cond_7

    .line 158
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    iget-object v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v5

    if-ne v5, v3, :cond_8

    const/4 v3, 0x1

    :goto_2
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    invoke-static {v4, v2, v3, v5}, Lcom/cerience/reader/pdf/DecryptStream;->aesDecryptBlock(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;[BZZ)V

    .line 160
    .end local v1    # "i":I
    :cond_6
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I

    move-result v3

    if-ne v3, v6, :cond_9

    .line 161
    const/4 v0, -0x1

    .line 162
    goto :goto_0

    .line 153
    .restart local v1    # "i":I
    :cond_7
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    if-eq v0, v3, :cond_0

    .line 156
    int-to-byte v4, v0

    aput-byte v4, v2, v1

    .line 152
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 158
    :cond_8
    const/4 v3, 0x0

    goto :goto_2

    .line 163
    .end local v1    # "i":I
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I

    move-result v5

    add-int/lit8 v6, v5, 0x1

    invoke-static {v4, v6}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;I)V

    aget-byte v3, v3, v5

    and-int/lit16 v0, v3, 0xff

    goto/16 :goto_0

    .line 131
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public bridge synthetic getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNextStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 0

    .prologue
    .line 312
    return-object p0
.end method

.method isBinary(Z)Z
    .locals 1
    .param p1, "last"    # Z

    .prologue
    .line 308
    iget-object v0, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 7

    .prologue
    const/16 v6, 0x10

    const/4 v3, -0x1

    .line 172
    new-array v2, v6, [B

    .line 175
    .local v2, "in":[B
    const/4 v0, -0x1

    .line 176
    .local v0, "c":I
    iget v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->algo:I

    packed-switch v4, :pswitch_data_0

    :goto_0
    move v3, v0

    .line 212
    :cond_0
    return v3

    .line 178
    :pswitch_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v4

    if-ne v4, v3, :cond_1

    .line 179
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 180
    if-eq v0, v3, :cond_1

    .line 181
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    int-to-byte v5, v0

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/DecryptStream;->rc4DecryptByte(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;B)B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    .line 184
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v0

    .line 185
    goto :goto_0

    .line 187
    :pswitch_1
    iget-boolean v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    if-eqz v4, :cond_5

    .line 188
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    if-nez v3, :cond_2

    .line 189
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DecryptStream;->encryptAes()[B

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    .line 190
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    if-eqz v3, :cond_3

    iget v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptPtr:I

    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    array-length v4, v4

    if-lt v3, v4, :cond_4

    .line 191
    :cond_3
    const/4 v0, -0x1

    goto :goto_0

    .line 193
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptBuf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptPtr:I

    aget-byte v0, v3, v4

    .line 194
    goto :goto_0

    .line 195
    :cond_5
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I

    move-result v4

    if-ne v4, v6, :cond_6

    .line 196
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v6, :cond_7

    .line 202
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    iget-object v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->lookChar()I

    move-result v5

    if-ne v5, v3, :cond_8

    const/4 v3, 0x1

    :goto_2
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    invoke-static {v4, v2, v3, v5}, Lcom/cerience/reader/pdf/DecryptStream;->aesDecryptBlock(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;[BZZ)V

    .line 204
    .end local v1    # "i":I
    :cond_6
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I

    move-result v3

    if-ne v3, v6, :cond_9

    .line 205
    const/4 v0, -0x1

    .line 206
    goto :goto_0

    .line 197
    .restart local v1    # "i":I
    :cond_7
    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    if-eq v0, v3, :cond_0

    .line 200
    int-to-byte v4, v0

    aput-byte v4, v2, v1

    .line 196
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 202
    :cond_8
    const/4 v3, 0x0

    goto :goto_2

    .line 207
    .end local v1    # "i":I
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v3}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$3(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)I

    move-result v4

    aget-byte v3, v3, v4

    and-int/lit16 v0, v3, 0xff

    goto/16 :goto_0

    .line 176
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method readFully()[B
    .locals 14

    .prologue
    const/16 v13, 0x400

    const/4 v12, -0x1

    .line 219
    const/4 v5, 0x0

    .line 220
    .local v5, "outBuf":[B
    iget v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->algo:I

    packed-switch v11, :pswitch_data_0

    .line 266
    :cond_0
    :goto_0
    return-object v5

    .line 222
    :pswitch_0
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v11, v11, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v11, :cond_1

    .line 224
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v1, Lcom/cerience/reader/pdf/FileStream;

    .line 225
    .local v1, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/FileStream;->reset()V

    .line 226
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/FileStream;->readFully()[B

    move-result-object v5

    .line 227
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/FileStream;->close()V

    .line 238
    .end local v1    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    :goto_1
    array-length v3, v5

    .line 239
    .local v3, "len":I
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v11}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$4(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v7

    .line 240
    .local v7, "stateX":I
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v11}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$5(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)I

    move-result v8

    .line 241
    .local v8, "stateY":I
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v11}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$6(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)[I

    move-result-object v6

    .line 242
    .local v6, "state":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    if-ge v2, v3, :cond_0

    .line 244
    add-int/lit8 v11, v7, 0x1

    rem-int/lit16 v7, v11, 0x100

    .line 245
    aget v11, v6, v7

    add-int/2addr v11, v8

    rem-int/lit16 v8, v11, 0x100

    .line 246
    aget v9, v6, v7

    .line 247
    .local v9, "tx":I
    aget v10, v6, v8

    .line 248
    .local v10, "ty":I
    aput v10, v6, v7

    .line 249
    aput v9, v6, v8

    .line 250
    aget-byte v11, v5, v2

    add-int v12, v9, v10

    rem-int/lit16 v12, v12, 0x100

    aget v12, v6, v12

    xor-int/2addr v11, v12

    int-to-byte v11, v11

    aput-byte v11, v5, v2

    .line 242
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 229
    .end local v2    # "i":I
    .end local v3    # "len":I
    .end local v6    # "state":[I
    .end local v7    # "stateX":I
    .end local v8    # "stateY":I
    .end local v9    # "tx":I
    .end local v10    # "ty":I
    :cond_1
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 230
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4, v13}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 232
    .local v4, "os":Ljava/io/ByteArrayOutputStream;
    :goto_3
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "ch":I
    if-ne v0, v12, :cond_2

    .line 235
    iget-object v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 236
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    goto :goto_1

    .line 233
    :cond_2
    int-to-byte v11, v0

    invoke-virtual {v4, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_3

    .line 254
    .end local v0    # "ch":I
    .end local v4    # "os":Ljava/io/ByteArrayOutputStream;
    :pswitch_1
    iget-boolean v11, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    if-eqz v11, :cond_3

    .line 255
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DecryptStream;->encryptAes()[B

    move-result-object v5

    .line 256
    goto :goto_0

    .line 257
    :cond_3
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4, v13}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 259
    .restart local v4    # "os":Ljava/io/ByteArrayOutputStream;
    :goto_4
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/DecryptStream;->getChar()I

    move-result v0

    .restart local v0    # "ch":I
    if-ne v0, v12, :cond_4

    .line 262
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    goto/16 :goto_0

    .line 260
    :cond_4
    int-to-byte v11, v0

    invoke-virtual {v4, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_4

    .line 220
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public reset()V
    .locals 6

    .prologue
    const/16 v5, 0x10

    const/4 v4, 0x0

    .line 105
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 106
    iget v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->algo:I

    packed-switch v1, :pswitch_data_0

    .line 124
    :cond_0
    :goto_0
    return-void

    .line 108
    :pswitch_0
    new-instance v1, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    .line 109
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v2, v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    invoke-static {v1, v4}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    .line 110
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    iget v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKeyLength:I

    iget-object v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/pdf/DecryptStream;->rc4InitKey([BILcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;)V

    .line 111
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->rc4State:Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;

    const/4 v2, -0x1

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;->access$2(Lcom/cerience/reader/pdf/DecryptStream$DecryptRC4State;I)V

    goto :goto_0

    .line 114
    :pswitch_1
    new-instance v1, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    .line 115
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKey:[B

    iget v3, p0, Lcom/cerience/reader/pdf/DecryptStream;->objKeyLength:I

    invoke-static {v1, v2, v3}, Lcom/cerience/reader/pdf/DecryptStream;->aesKeyExpansion(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;[BI)V

    .line 116
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-lt v0, v5, :cond_1

    .line 119
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v1, v5}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$1(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;I)V

    .line 120
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    if-eqz v1, :cond_0

    .line 121
    iput v4, p0, Lcom/cerience/reader/pdf/DecryptStream;->cryptPtr:I

    goto :goto_0

    .line 117
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/DecryptStream;->aesState:Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;->access$0(Lcom/cerience/reader/pdf/DecryptStream$DecryptAESState;)[B

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/pdf/DecryptStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 116
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 106
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method setEncrypting(Z)V
    .locals 0
    .param p1, "flag"    # Z

    .prologue
    .line 99
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/DecryptStream;->encrypting:Z

    .line 100
    return-void
.end method
