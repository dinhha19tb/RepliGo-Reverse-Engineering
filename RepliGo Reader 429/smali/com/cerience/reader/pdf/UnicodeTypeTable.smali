.class Lcom/cerience/reader/pdf/UnicodeTypeTable;
.super Ljava/lang/Object;
.source "UnicodeTypeTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;,
        Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;
    }
.end annotation


# static fields
.field private static final caseTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

.field private static final caseTable00:[I

.field private static final caseTable01:[I

.field private static final caseTable02:[I

.field private static final caseTable03:[I

.field private static final caseTable04:[I

.field private static final caseTable05:[I

.field private static final caseTable1e:[I

.field private static final caseTable1f:[I

.field private static final caseTable21:[I

.field private static final caseTable24:[I

.field private static final caseTableff:[I

.field private static final typeTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/16 v8, 0x100

    const/16 v7, 0x4e

    const/16 v6, 0x58

    const/16 v5, 0x4c

    const/4 v4, 0x0

    .line 32
    new-array v0, v8, [Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const/4 v1, 0x0

    .line 33
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLNNNNNNNNNNLNNNNLNNNNNLLLLLLLLLLLLLLLLLLLLLLLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 34
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 35
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLNNNNNNNNNNNNNNLLNNNNNNNNNNNNNNLLLLLNNNNNNNNNLNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 36
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLNNNNNNNNNNNLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 37
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 38
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNRNRNNRNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRR"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 39
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "RRRRNNNNNNNNNRNNNNNNNNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNRRRNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNNNNNNRNNNNNNNRRNNNNNNNRRNNNNNNNNNNRRRRRR"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 40
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "RRRRRRRRRRRRRRNNRNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNNNNNNNNNNNNNNNNNNNNNNNNNNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNNNNNNNNNNRNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 41
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 42
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLNNNNNNNNLLLLNLLLNNNNLLLLLLLLLLLLLNNLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLNNNNLLLLLLLLNLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLNNLLLLLLLNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 43
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLNNNNNNNNLLLLNLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 44
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLNLNNNLLLLLLLLLNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLLLLLLLLLLLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 45
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNLLLLNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 46
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLLLLLLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNLLLLLLLNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 47
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLNNNNNNNNNNNNLLLLLLLNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLNNNNNNNNNLLLLLLLLLLNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 48
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLNLNLNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNLNNNNNLNNLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 49
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNLNNNNNNLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 50
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 51
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 52
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 53
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 54
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 55
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 56
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNLLLLLLLLNLLNNNNNNNNNNNLLLLLLLNLNLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 57
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 58
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNLLLLNNNNNLLLLLLNLLLLLLNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 59
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 60
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 61
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 62
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 63
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 64
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLNNNLLLLLLLLLLLNNNLLLLLLLLLLLLNNNNLLLLLLLLLLLLLNNNLLLLLLLLLLLLLNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 65
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNLRNNNNNNNNNNNNNNNNNNNNNNNNNNLRNLRNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLNNNNNNNNNNNNNLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x21

    .line 66
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNLNNNNLNNLLLLLLLLLLNLNNNLLLLLNNNNNNLNLNLNLLLLNLLLNLLLLLLLNNLLLLNNNNNLLLLLNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x22

    .line 67
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x23

    .line 68
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 69
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 70
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 71
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 72
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 73
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x29

    .line 74
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 75
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    .line 76
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 77
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 78
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 79
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    .line 80
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v7}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 81
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNLLLNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLNNNNNNNLLLLLNNLLLLLNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNLLLNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x31

    .line 82
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x32

    .line 83
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNLLLLLLLLLLLLNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x33

    .line 84
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 85
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x35

    .line 86
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x36

    .line 87
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x37

    .line 88
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 89
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x39

    .line 90
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    .line 91
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    .line 92
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 93
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    .line 94
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    .line 95
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    .line 96
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 97
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x41

    .line 98
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x42

    .line 99
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x43

    .line 100
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 101
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x45

    .line 102
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x46

    .line 103
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x47

    .line 104
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 105
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x49

    .line 106
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 107
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    .line 108
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    .line 109
    new-instance v1, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v1, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v1, v0, v5

    const/16 v1, 0x4d

    .line 110
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    .line 111
    new-instance v1, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v1, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v1, v0, v7

    const/16 v1, 0x4f

    .line 112
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 113
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x51

    .line 114
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 115
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x53

    .line 116
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 117
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x55

    .line 118
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 119
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x57

    .line 120
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    .line 121
    new-instance v1, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v1, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v1, v0, v6

    const/16 v1, 0x59

    .line 122
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 123
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    .line 124
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 125
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    .line 126
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    .line 127
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    .line 128
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 129
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x61

    .line 130
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x62

    .line 131
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x63

    .line 132
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 133
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x65

    .line 134
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 135
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x67

    .line 136
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 137
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x69

    .line 138
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 139
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    .line 140
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 141
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    .line 142
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 143
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    .line 144
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 145
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x71

    .line 146
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x72

    .line 147
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x73

    .line 148
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 149
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x75

    .line 150
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x76

    .line 151
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x77

    .line 152
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 153
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x79

    .line 154
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    .line 155
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    .line 156
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 157
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    .line 158
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    .line 159
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    .line 160
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x80

    .line 161
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x81

    .line 162
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x82

    .line 163
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x83

    .line 164
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x84

    .line 165
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x85

    .line 166
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x86

    .line 167
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x87

    .line 168
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x88

    .line 169
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x89

    .line 170
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    .line 171
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    .line 172
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    .line 173
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    .line 174
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    .line 175
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    .line 176
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x90

    .line 177
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x91

    .line 178
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x92

    .line 179
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x93

    .line 180
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x94

    .line 181
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x95

    .line 182
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x96

    .line 183
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x97

    .line 184
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x98

    .line 185
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x99

    .line 186
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    .line 187
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    .line 188
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    .line 189
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    .line 190
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    .line 191
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    .line 192
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    .line 193
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    .line 194
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    .line 195
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    .line 196
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    .line 197
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    .line 198
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    .line 199
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    .line 200
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    .line 201
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xa9

    .line 202
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xaa

    .line 203
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xab

    .line 204
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xac

    .line 205
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xad

    .line 206
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xae

    .line 207
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xaf

    .line 208
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    .line 209
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    .line 210
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    .line 211
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    .line 212
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    .line 213
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    .line 214
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    .line 215
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    .line 216
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    .line 217
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    .line 218
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xba

    .line 219
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    .line 220
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    .line 221
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    .line 222
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    .line 223
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    .line 224
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc0

    .line 225
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    .line 226
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    .line 227
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc3

    .line 228
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc4

    .line 229
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    .line 230
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    .line 231
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    .line 232
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    .line 233
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    .line 234
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xca

    .line 235
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xcb

    .line 236
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xcc

    .line 237
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xcd

    .line 238
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xce

    .line 239
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xcf

    .line 240
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    .line 241
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd1

    .line 242
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd2

    .line 243
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd3

    .line 244
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd4

    .line 245
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    .line 246
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    .line 247
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    .line 248
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    .line 249
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    .line 250
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xda

    .line 251
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xdb

    .line 252
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xdc

    .line 253
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xdd

    .line 254
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xde

    .line 255
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xdf

    .line 256
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe0

    .line 257
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe1

    .line 258
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe2

    .line 259
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe3

    .line 260
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe4

    .line 261
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe5

    .line 262
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe6

    .line 263
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe7

    .line 264
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe8

    .line 265
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xe9

    .line 266
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xea

    .line 267
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xeb

    .line 268
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xec

    .line 269
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xed

    .line 270
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xee

    .line 271
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xef

    .line 272
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf0

    .line 273
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf1

    .line 274
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf2

    .line 275
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf3

    .line 276
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf4

    .line 277
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf5

    .line 278
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf6

    .line 279
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf7

    .line 280
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf8

    .line 281
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xf9

    .line 282
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xfa

    .line 283
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    invoke-direct {v2, v4, v5}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xfb

    .line 284
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "LLLLLLLLLLLLLLLLLLLLLLLLRRRRRRNRRRRRRRRRRNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRR"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xfc

    .line 285
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const/16 v3, 0x52

    invoke-direct {v2, v4, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xfd

    .line 286
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "RRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xfe

    .line 287
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRNNN"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    const/16 v1, 0xff

    .line 288
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    const-string v3, "NNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNNLL"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;-><init>(Ljava/lang/String;C)V

    aput-object v2, v0, v1

    .line 32
    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->typeTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    .line 291
    new-array v0, v8, [I

    const/4 v1, 0x1

    .line 292
    const/4 v2, 0x1

    aput v2, v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x2

    aput v2, v0, v1

    const/4 v1, 0x3

    const/4 v2, 0x3

    aput v2, v0, v1

    const/4 v1, 0x4

    const/4 v2, 0x4

    aput v2, v0, v1

    const/4 v1, 0x5

    const/4 v2, 0x5

    aput v2, v0, v1

    const/4 v1, 0x6

    const/4 v2, 0x6

    aput v2, v0, v1

    const/4 v1, 0x7

    const/4 v2, 0x7

    aput v2, v0, v1

    const/16 v1, 0x8

    .line 293
    const/16 v2, 0x8

    aput v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0x9

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0xa

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0xb

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0xc

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0xd

    aput v2, v0, v1

    const/16 v1, 0xe

    const/16 v2, 0xe

    aput v2, v0, v1

    const/16 v1, 0xf

    const/16 v2, 0xf

    aput v2, v0, v1

    const/16 v1, 0x10

    .line 294
    const/16 v2, 0x10

    aput v2, v0, v1

    const/16 v1, 0x11

    const/16 v2, 0x11

    aput v2, v0, v1

    const/16 v1, 0x12

    const/16 v2, 0x12

    aput v2, v0, v1

    const/16 v1, 0x13

    const/16 v2, 0x13

    aput v2, v0, v1

    const/16 v1, 0x14

    const/16 v2, 0x14

    aput v2, v0, v1

    const/16 v1, 0x15

    const/16 v2, 0x15

    aput v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0x16

    aput v2, v0, v1

    const/16 v1, 0x17

    const/16 v2, 0x17

    aput v2, v0, v1

    const/16 v1, 0x18

    .line 295
    const/16 v2, 0x18

    aput v2, v0, v1

    const/16 v1, 0x19

    const/16 v2, 0x19

    aput v2, v0, v1

    const/16 v1, 0x1a

    const/16 v2, 0x1a

    aput v2, v0, v1

    const/16 v1, 0x1b

    const/16 v2, 0x1b

    aput v2, v0, v1

    const/16 v1, 0x1c

    const/16 v2, 0x1c

    aput v2, v0, v1

    const/16 v1, 0x1d

    const/16 v2, 0x1d

    aput v2, v0, v1

    const/16 v1, 0x1e

    const/16 v2, 0x1e

    aput v2, v0, v1

    const/16 v1, 0x1f

    const/16 v2, 0x1f

    aput v2, v0, v1

    const/16 v1, 0x20

    .line 296
    const/16 v2, 0x20

    aput v2, v0, v1

    const/16 v1, 0x21

    const/16 v2, 0x21

    aput v2, v0, v1

    const/16 v1, 0x22

    const/16 v2, 0x22

    aput v2, v0, v1

    const/16 v1, 0x23

    const/16 v2, 0x23

    aput v2, v0, v1

    const/16 v1, 0x24

    const/16 v2, 0x24

    aput v2, v0, v1

    const/16 v1, 0x25

    const/16 v2, 0x25

    aput v2, v0, v1

    const/16 v1, 0x26

    const/16 v2, 0x26

    aput v2, v0, v1

    const/16 v1, 0x27

    const/16 v2, 0x27

    aput v2, v0, v1

    const/16 v1, 0x28

    .line 297
    const/16 v2, 0x28

    aput v2, v0, v1

    const/16 v1, 0x29

    const/16 v2, 0x29

    aput v2, v0, v1

    const/16 v1, 0x2a

    const/16 v2, 0x2a

    aput v2, v0, v1

    const/16 v1, 0x2b

    const/16 v2, 0x2b

    aput v2, v0, v1

    const/16 v1, 0x2c

    const/16 v2, 0x2c

    aput v2, v0, v1

    const/16 v1, 0x2d

    const/16 v2, 0x2d

    aput v2, v0, v1

    const/16 v1, 0x2e

    const/16 v2, 0x2e

    aput v2, v0, v1

    const/16 v1, 0x2f

    const/16 v2, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x30

    .line 298
    const/16 v2, 0x30

    aput v2, v0, v1

    const/16 v1, 0x31

    const/16 v2, 0x31

    aput v2, v0, v1

    const/16 v1, 0x32

    const/16 v2, 0x32

    aput v2, v0, v1

    const/16 v1, 0x33

    const/16 v2, 0x33

    aput v2, v0, v1

    const/16 v1, 0x34

    const/16 v2, 0x34

    aput v2, v0, v1

    const/16 v1, 0x35

    const/16 v2, 0x35

    aput v2, v0, v1

    const/16 v1, 0x36

    const/16 v2, 0x36

    aput v2, v0, v1

    const/16 v1, 0x37

    const/16 v2, 0x37

    aput v2, v0, v1

    const/16 v1, 0x38

    .line 299
    const/16 v2, 0x38

    aput v2, v0, v1

    const/16 v1, 0x39

    const/16 v2, 0x39

    aput v2, v0, v1

    const/16 v1, 0x3a

    const/16 v2, 0x3a

    aput v2, v0, v1

    const/16 v1, 0x3b

    const/16 v2, 0x3b

    aput v2, v0, v1

    const/16 v1, 0x3c

    const/16 v2, 0x3c

    aput v2, v0, v1

    const/16 v1, 0x3d

    const/16 v2, 0x3d

    aput v2, v0, v1

    const/16 v1, 0x3e

    const/16 v2, 0x3e

    aput v2, v0, v1

    const/16 v1, 0x3f

    const/16 v2, 0x3f

    aput v2, v0, v1

    const/16 v1, 0x40

    .line 300
    const/16 v2, 0x40

    aput v2, v0, v1

    const/16 v1, 0x41

    const/16 v2, 0x61

    aput v2, v0, v1

    const/16 v1, 0x42

    const/16 v2, 0x62

    aput v2, v0, v1

    const/16 v1, 0x43

    const/16 v2, 0x63

    aput v2, v0, v1

    const/16 v1, 0x44

    const/16 v2, 0x64

    aput v2, v0, v1

    const/16 v1, 0x45

    const/16 v2, 0x65

    aput v2, v0, v1

    const/16 v1, 0x46

    const/16 v2, 0x66

    aput v2, v0, v1

    const/16 v1, 0x47

    const/16 v2, 0x67

    aput v2, v0, v1

    const/16 v1, 0x48

    .line 301
    const/16 v2, 0x68

    aput v2, v0, v1

    const/16 v1, 0x49

    const/16 v2, 0x69

    aput v2, v0, v1

    const/16 v1, 0x4a

    const/16 v2, 0x6a

    aput v2, v0, v1

    const/16 v1, 0x4b

    const/16 v2, 0x6b

    aput v2, v0, v1

    const/16 v1, 0x6c

    aput v1, v0, v5

    const/16 v1, 0x4d

    const/16 v2, 0x6d

    aput v2, v0, v1

    const/16 v1, 0x6e

    aput v1, v0, v7

    const/16 v1, 0x4f

    const/16 v2, 0x6f

    aput v2, v0, v1

    const/16 v1, 0x50

    .line 302
    const/16 v2, 0x70

    aput v2, v0, v1

    const/16 v1, 0x51

    const/16 v2, 0x71

    aput v2, v0, v1

    const/16 v1, 0x52

    const/16 v2, 0x72

    aput v2, v0, v1

    const/16 v1, 0x53

    const/16 v2, 0x73

    aput v2, v0, v1

    const/16 v1, 0x54

    const/16 v2, 0x74

    aput v2, v0, v1

    const/16 v1, 0x55

    const/16 v2, 0x75

    aput v2, v0, v1

    const/16 v1, 0x56

    const/16 v2, 0x76

    aput v2, v0, v1

    const/16 v1, 0x57

    const/16 v2, 0x77

    aput v2, v0, v1

    .line 303
    const/16 v1, 0x78

    aput v1, v0, v6

    const/16 v1, 0x59

    const/16 v2, 0x79

    aput v2, v0, v1

    const/16 v1, 0x5a

    const/16 v2, 0x7a

    aput v2, v0, v1

    const/16 v1, 0x5b

    const/16 v2, 0x5b

    aput v2, v0, v1

    const/16 v1, 0x5c

    const/16 v2, 0x5c

    aput v2, v0, v1

    const/16 v1, 0x5d

    const/16 v2, 0x5d

    aput v2, v0, v1

    const/16 v1, 0x5e

    const/16 v2, 0x5e

    aput v2, v0, v1

    const/16 v1, 0x5f

    const/16 v2, 0x5f

    aput v2, v0, v1

    const/16 v1, 0x60

    .line 304
    const/16 v2, 0x60

    aput v2, v0, v1

    const/16 v1, 0x61

    const/16 v2, 0x61

    aput v2, v0, v1

    const/16 v1, 0x62

    const/16 v2, 0x62

    aput v2, v0, v1

    const/16 v1, 0x63

    const/16 v2, 0x63

    aput v2, v0, v1

    const/16 v1, 0x64

    const/16 v2, 0x64

    aput v2, v0, v1

    const/16 v1, 0x65

    const/16 v2, 0x65

    aput v2, v0, v1

    const/16 v1, 0x66

    const/16 v2, 0x66

    aput v2, v0, v1

    const/16 v1, 0x67

    const/16 v2, 0x67

    aput v2, v0, v1

    const/16 v1, 0x68

    .line 305
    const/16 v2, 0x68

    aput v2, v0, v1

    const/16 v1, 0x69

    const/16 v2, 0x69

    aput v2, v0, v1

    const/16 v1, 0x6a

    const/16 v2, 0x6a

    aput v2, v0, v1

    const/16 v1, 0x6b

    const/16 v2, 0x6b

    aput v2, v0, v1

    const/16 v1, 0x6c

    const/16 v2, 0x6c

    aput v2, v0, v1

    const/16 v1, 0x6d

    const/16 v2, 0x6d

    aput v2, v0, v1

    const/16 v1, 0x6e

    const/16 v2, 0x6e

    aput v2, v0, v1

    const/16 v1, 0x6f

    const/16 v2, 0x6f

    aput v2, v0, v1

    const/16 v1, 0x70

    .line 306
    const/16 v2, 0x70

    aput v2, v0, v1

    const/16 v1, 0x71

    const/16 v2, 0x71

    aput v2, v0, v1

    const/16 v1, 0x72

    const/16 v2, 0x72

    aput v2, v0, v1

    const/16 v1, 0x73

    const/16 v2, 0x73

    aput v2, v0, v1

    const/16 v1, 0x74

    const/16 v2, 0x74

    aput v2, v0, v1

    const/16 v1, 0x75

    const/16 v2, 0x75

    aput v2, v0, v1

    const/16 v1, 0x76

    const/16 v2, 0x76

    aput v2, v0, v1

    const/16 v1, 0x77

    const/16 v2, 0x77

    aput v2, v0, v1

    const/16 v1, 0x78

    .line 307
    const/16 v2, 0x78

    aput v2, v0, v1

    const/16 v1, 0x79

    const/16 v2, 0x79

    aput v2, v0, v1

    const/16 v1, 0x7a

    const/16 v2, 0x7a

    aput v2, v0, v1

    const/16 v1, 0x7b

    const/16 v2, 0x7b

    aput v2, v0, v1

    const/16 v1, 0x7c

    const/16 v2, 0x7c

    aput v2, v0, v1

    const/16 v1, 0x7d

    const/16 v2, 0x7d

    aput v2, v0, v1

    const/16 v1, 0x7e

    const/16 v2, 0x7e

    aput v2, v0, v1

    const/16 v1, 0x7f

    const/16 v2, 0x7f

    aput v2, v0, v1

    const/16 v1, 0x80

    .line 308
    const/16 v2, 0x80

    aput v2, v0, v1

    const/16 v1, 0x81

    const/16 v2, 0x81

    aput v2, v0, v1

    const/16 v1, 0x82

    const/16 v2, 0x82

    aput v2, v0, v1

    const/16 v1, 0x83

    const/16 v2, 0x83

    aput v2, v0, v1

    const/16 v1, 0x84

    const/16 v2, 0x84

    aput v2, v0, v1

    const/16 v1, 0x85

    const/16 v2, 0x85

    aput v2, v0, v1

    const/16 v1, 0x86

    const/16 v2, 0x86

    aput v2, v0, v1

    const/16 v1, 0x87

    const/16 v2, 0x87

    aput v2, v0, v1

    const/16 v1, 0x88

    .line 309
    const/16 v2, 0x88

    aput v2, v0, v1

    const/16 v1, 0x89

    const/16 v2, 0x89

    aput v2, v0, v1

    const/16 v1, 0x8a

    const/16 v2, 0x8a

    aput v2, v0, v1

    const/16 v1, 0x8b

    const/16 v2, 0x8b

    aput v2, v0, v1

    const/16 v1, 0x8c

    const/16 v2, 0x8c

    aput v2, v0, v1

    const/16 v1, 0x8d

    const/16 v2, 0x8d

    aput v2, v0, v1

    const/16 v1, 0x8e

    const/16 v2, 0x8e

    aput v2, v0, v1

    const/16 v1, 0x8f

    const/16 v2, 0x8f

    aput v2, v0, v1

    const/16 v1, 0x90

    .line 310
    const/16 v2, 0x90

    aput v2, v0, v1

    const/16 v1, 0x91

    const/16 v2, 0x91

    aput v2, v0, v1

    const/16 v1, 0x92

    const/16 v2, 0x92

    aput v2, v0, v1

    const/16 v1, 0x93

    const/16 v2, 0x93

    aput v2, v0, v1

    const/16 v1, 0x94

    const/16 v2, 0x94

    aput v2, v0, v1

    const/16 v1, 0x95

    const/16 v2, 0x95

    aput v2, v0, v1

    const/16 v1, 0x96

    const/16 v2, 0x96

    aput v2, v0, v1

    const/16 v1, 0x97

    const/16 v2, 0x97

    aput v2, v0, v1

    const/16 v1, 0x98

    .line 311
    const/16 v2, 0x98

    aput v2, v0, v1

    const/16 v1, 0x99

    const/16 v2, 0x99

    aput v2, v0, v1

    const/16 v1, 0x9a

    const/16 v2, 0x9a

    aput v2, v0, v1

    const/16 v1, 0x9b

    const/16 v2, 0x9b

    aput v2, v0, v1

    const/16 v1, 0x9c

    const/16 v2, 0x9c

    aput v2, v0, v1

    const/16 v1, 0x9d

    const/16 v2, 0x9d

    aput v2, v0, v1

    const/16 v1, 0x9e

    const/16 v2, 0x9e

    aput v2, v0, v1

    const/16 v1, 0x9f

    const/16 v2, 0x9f

    aput v2, v0, v1

    const/16 v1, 0xa0

    .line 312
    const/16 v2, 0xa0

    aput v2, v0, v1

    const/16 v1, 0xa1

    const/16 v2, 0xa1

    aput v2, v0, v1

    const/16 v1, 0xa2

    const/16 v2, 0xa2

    aput v2, v0, v1

    const/16 v1, 0xa3

    const/16 v2, 0xa3

    aput v2, v0, v1

    const/16 v1, 0xa4

    const/16 v2, 0xa4

    aput v2, v0, v1

    const/16 v1, 0xa5

    const/16 v2, 0xa5

    aput v2, v0, v1

    const/16 v1, 0xa6

    const/16 v2, 0xa6

    aput v2, v0, v1

    const/16 v1, 0xa7

    const/16 v2, 0xa7

    aput v2, v0, v1

    const/16 v1, 0xa8

    .line 313
    const/16 v2, 0xa8

    aput v2, v0, v1

    const/16 v1, 0xa9

    const/16 v2, 0xa9

    aput v2, v0, v1

    const/16 v1, 0xaa

    const/16 v2, 0xaa

    aput v2, v0, v1

    const/16 v1, 0xab

    const/16 v2, 0xab

    aput v2, v0, v1

    const/16 v1, 0xac

    const/16 v2, 0xac

    aput v2, v0, v1

    const/16 v1, 0xad

    const/16 v2, 0xad

    aput v2, v0, v1

    const/16 v1, 0xae

    const/16 v2, 0xae

    aput v2, v0, v1

    const/16 v1, 0xaf

    const/16 v2, 0xaf

    aput v2, v0, v1

    const/16 v1, 0xb0

    .line 314
    const/16 v2, 0xb0

    aput v2, v0, v1

    const/16 v1, 0xb1

    const/16 v2, 0xb1

    aput v2, v0, v1

    const/16 v1, 0xb2

    const/16 v2, 0xb2

    aput v2, v0, v1

    const/16 v1, 0xb3

    const/16 v2, 0xb3

    aput v2, v0, v1

    const/16 v1, 0xb4

    const/16 v2, 0xb4

    aput v2, v0, v1

    const/16 v1, 0xb5

    const/16 v2, 0x3bc

    aput v2, v0, v1

    const/16 v1, 0xb6

    const/16 v2, 0xb6

    aput v2, v0, v1

    const/16 v1, 0xb7

    const/16 v2, 0xb7

    aput v2, v0, v1

    const/16 v1, 0xb8

    .line 315
    const/16 v2, 0xb8

    aput v2, v0, v1

    const/16 v1, 0xb9

    const/16 v2, 0xb9

    aput v2, v0, v1

    const/16 v1, 0xba

    const/16 v2, 0xba

    aput v2, v0, v1

    const/16 v1, 0xbb

    const/16 v2, 0xbb

    aput v2, v0, v1

    const/16 v1, 0xbc

    const/16 v2, 0xbc

    aput v2, v0, v1

    const/16 v1, 0xbd

    const/16 v2, 0xbd

    aput v2, v0, v1

    const/16 v1, 0xbe

    const/16 v2, 0xbe

    aput v2, v0, v1

    const/16 v1, 0xbf

    const/16 v2, 0xbf

    aput v2, v0, v1

    const/16 v1, 0xc0

    .line 316
    const/16 v2, 0xe0

    aput v2, v0, v1

    const/16 v1, 0xc1

    const/16 v2, 0xe1

    aput v2, v0, v1

    const/16 v1, 0xc2

    const/16 v2, 0xe2

    aput v2, v0, v1

    const/16 v1, 0xc3

    const/16 v2, 0xe3

    aput v2, v0, v1

    const/16 v1, 0xc4

    const/16 v2, 0xe4

    aput v2, v0, v1

    const/16 v1, 0xc5

    const/16 v2, 0xe5

    aput v2, v0, v1

    const/16 v1, 0xc6

    const/16 v2, 0xe6

    aput v2, v0, v1

    const/16 v1, 0xc7

    const/16 v2, 0xe7

    aput v2, v0, v1

    const/16 v1, 0xc8

    .line 317
    const/16 v2, 0xe8

    aput v2, v0, v1

    const/16 v1, 0xc9

    const/16 v2, 0xe9

    aput v2, v0, v1

    const/16 v1, 0xca

    const/16 v2, 0xea

    aput v2, v0, v1

    const/16 v1, 0xcb

    const/16 v2, 0xeb

    aput v2, v0, v1

    const/16 v1, 0xcc

    const/16 v2, 0xec

    aput v2, v0, v1

    const/16 v1, 0xcd

    const/16 v2, 0xed

    aput v2, v0, v1

    const/16 v1, 0xce

    const/16 v2, 0xee

    aput v2, v0, v1

    const/16 v1, 0xcf

    const/16 v2, 0xef

    aput v2, v0, v1

    const/16 v1, 0xd0

    .line 318
    const/16 v2, 0xf0

    aput v2, v0, v1

    const/16 v1, 0xd1

    const/16 v2, 0xf1

    aput v2, v0, v1

    const/16 v1, 0xd2

    const/16 v2, 0xf2

    aput v2, v0, v1

    const/16 v1, 0xd3

    const/16 v2, 0xf3

    aput v2, v0, v1

    const/16 v1, 0xd4

    const/16 v2, 0xf4

    aput v2, v0, v1

    const/16 v1, 0xd5

    const/16 v2, 0xf5

    aput v2, v0, v1

    const/16 v1, 0xd6

    const/16 v2, 0xf6

    aput v2, v0, v1

    const/16 v1, 0xd7

    const/16 v2, 0xd7

    aput v2, v0, v1

    const/16 v1, 0xd8

    .line 319
    const/16 v2, 0xf8

    aput v2, v0, v1

    const/16 v1, 0xd9

    const/16 v2, 0xf9

    aput v2, v0, v1

    const/16 v1, 0xda

    const/16 v2, 0xfa

    aput v2, v0, v1

    const/16 v1, 0xdb

    const/16 v2, 0xfb

    aput v2, v0, v1

    const/16 v1, 0xdc

    const/16 v2, 0xfc

    aput v2, v0, v1

    const/16 v1, 0xdd

    const/16 v2, 0xfd

    aput v2, v0, v1

    const/16 v1, 0xde

    const/16 v2, 0xfe

    aput v2, v0, v1

    const/16 v1, 0xdf

    const/16 v2, 0xdf

    aput v2, v0, v1

    const/16 v1, 0xe0

    .line 320
    const/16 v2, 0xe0

    aput v2, v0, v1

    const/16 v1, 0xe1

    const/16 v2, 0xe1

    aput v2, v0, v1

    const/16 v1, 0xe2

    const/16 v2, 0xe2

    aput v2, v0, v1

    const/16 v1, 0xe3

    const/16 v2, 0xe3

    aput v2, v0, v1

    const/16 v1, 0xe4

    const/16 v2, 0xe4

    aput v2, v0, v1

    const/16 v1, 0xe5

    const/16 v2, 0xe5

    aput v2, v0, v1

    const/16 v1, 0xe6

    const/16 v2, 0xe6

    aput v2, v0, v1

    const/16 v1, 0xe7

    const/16 v2, 0xe7

    aput v2, v0, v1

    const/16 v1, 0xe8

    .line 321
    const/16 v2, 0xe8

    aput v2, v0, v1

    const/16 v1, 0xe9

    const/16 v2, 0xe9

    aput v2, v0, v1

    const/16 v1, 0xea

    const/16 v2, 0xea

    aput v2, v0, v1

    const/16 v1, 0xeb

    const/16 v2, 0xeb

    aput v2, v0, v1

    const/16 v1, 0xec

    const/16 v2, 0xec

    aput v2, v0, v1

    const/16 v1, 0xed

    const/16 v2, 0xed

    aput v2, v0, v1

    const/16 v1, 0xee

    const/16 v2, 0xee

    aput v2, v0, v1

    const/16 v1, 0xef

    const/16 v2, 0xef

    aput v2, v0, v1

    const/16 v1, 0xf0

    .line 322
    const/16 v2, 0xf0

    aput v2, v0, v1

    const/16 v1, 0xf1

    const/16 v2, 0xf1

    aput v2, v0, v1

    const/16 v1, 0xf2

    const/16 v2, 0xf2

    aput v2, v0, v1

    const/16 v1, 0xf3

    const/16 v2, 0xf3

    aput v2, v0, v1

    const/16 v1, 0xf4

    const/16 v2, 0xf4

    aput v2, v0, v1

    const/16 v1, 0xf5

    const/16 v2, 0xf5

    aput v2, v0, v1

    const/16 v1, 0xf6

    const/16 v2, 0xf6

    aput v2, v0, v1

    const/16 v1, 0xf7

    const/16 v2, 0xf7

    aput v2, v0, v1

    const/16 v1, 0xf8

    .line 323
    const/16 v2, 0xf8

    aput v2, v0, v1

    const/16 v1, 0xf9

    const/16 v2, 0xf9

    aput v2, v0, v1

    const/16 v1, 0xfa

    const/16 v2, 0xfa

    aput v2, v0, v1

    const/16 v1, 0xfb

    const/16 v2, 0xfb

    aput v2, v0, v1

    const/16 v1, 0xfc

    const/16 v2, 0xfc

    aput v2, v0, v1

    const/16 v1, 0xfd

    const/16 v2, 0xfd

    aput v2, v0, v1

    const/16 v1, 0xfe

    const/16 v2, 0xfe

    aput v2, v0, v1

    const/16 v1, 0xff

    const/16 v2, 0xff

    aput v2, v0, v1

    .line 291
    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable00:[I

    .line 325
    new-array v0, v8, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable01:[I

    .line 359
    new-array v0, v8, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable02:[I

    .line 393
    new-array v0, v8, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable03:[I

    .line 427
    new-array v0, v8, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable04:[I

    .line 461
    new-array v0, v8, [I

    fill-array-data v0, :array_4

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable05:[I

    .line 495
    new-array v0, v8, [I

    fill-array-data v0, :array_5

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable1e:[I

    .line 529
    new-array v0, v8, [I

    fill-array-data v0, :array_6

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable1f:[I

    .line 563
    new-array v0, v8, [I

    fill-array-data v0, :array_7

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable21:[I

    .line 597
    new-array v0, v8, [I

    fill-array-data v0, :array_8

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable24:[I

    .line 631
    new-array v0, v8, [I

    fill-array-data v0, :array_9

    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTableff:[I

    .line 665
    new-array v0, v8, [Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    const/4 v1, 0x0

    .line 666
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable00:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 667
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable01:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 668
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable02:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 669
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable03:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 670
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable04:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 671
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable05:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 696
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable1e:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 697
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable1f:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/16 v1, 0x21

    .line 699
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable21:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 702
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable24:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    const/16 v1, 0xff

    .line 921
    new-instance v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    sget-object v3, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTableff:[I

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;-><init>([I)V

    aput-object v2, v0, v1

    .line 665
    sput-object v0, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    .line 922
    return-void

    .line 325
    nop

    :array_0
    .array-data 4
        0x101
        0x101
        0x103
        0x103
        0x105
        0x105
        0x107
        0x107
        0x109
        0x109
        0x10b
        0x10b
        0x10d
        0x10d
        0x10f
        0x10f
        0x111
        0x111
        0x113
        0x113
        0x115
        0x115
        0x117
        0x117
        0x119
        0x119
        0x11b
        0x11b
        0x11d
        0x11d
        0x11f
        0x11f
        0x121
        0x121
        0x123
        0x123
        0x125
        0x125
        0x127
        0x127
        0x129
        0x129
        0x12b
        0x12b
        0x12d
        0x12d
        0x12f
        0x12f
        0x130
        0x131
        0x133
        0x133
        0x135
        0x135
        0x137
        0x137
        0x138
        0x13a
        0x13a
        0x13c
        0x13c
        0x13e
        0x13e
        0x140
        0x140
        0x142
        0x142
        0x144
        0x144
        0x146
        0x146
        0x148
        0x148
        0x149
        0x14b
        0x14b
        0x14d
        0x14d
        0x14f
        0x14f
        0x151
        0x151
        0x153
        0x153
        0x155
        0x155
        0x157
        0x157
        0x159
        0x159
        0x15b
        0x15b
        0x15d
        0x15d
        0x15f
        0x15f
        0x161
        0x161
        0x163
        0x163
        0x165
        0x165
        0x167
        0x167
        0x169
        0x169
        0x16b
        0x16b
        0x16d
        0x16d
        0x16f
        0x16f
        0x171
        0x171
        0x173
        0x173
        0x175
        0x175
        0x177
        0x177
        0xff
        0x17a
        0x17a
        0x17c
        0x17c
        0x17e
        0x17e
        0x73
        0x180
        0x253
        0x183
        0x183
        0x185
        0x185
        0x254
        0x188
        0x188
        0x256
        0x257
        0x18c
        0x18c
        0x18d
        0x1dd
        0x259
        0x25b
        0x192
        0x192
        0x260
        0x263
        0x195
        0x269
        0x268
        0x199
        0x199
        0x19a
        0x19b
        0x26f
        0x272
        0x19e
        0x275
        0x1a1
        0x1a1
        0x1a3
        0x1a3
        0x1a5
        0x1a5
        0x280
        0x1a8
        0x1a8
        0x283
        0x1aa
        0x1ab
        0x1ad
        0x1ad
        0x288
        0x1b0
        0x1b0
        0x28a
        0x28b
        0x1b4
        0x1b4
        0x1b6
        0x1b6
        0x292
        0x1b9
        0x1b9
        0x1ba
        0x1bb
        0x1bd
        0x1bd
        0x1be
        0x1bf
        0x1c0
        0x1c1
        0x1c2
        0x1c3
        0x1c6
        0x1c6
        0x1c6
        0x1c9
        0x1c9
        0x1c9
        0x1cc
        0x1cc
        0x1cc
        0x1ce
        0x1ce
        0x1d0
        0x1d0
        0x1d2
        0x1d2
        0x1d4
        0x1d4
        0x1d6
        0x1d6
        0x1d8
        0x1d8
        0x1da
        0x1da
        0x1dc
        0x1dc
        0x1dd
        0x1df
        0x1df
        0x1e1
        0x1e1
        0x1e3
        0x1e3
        0x1e5
        0x1e5
        0x1e7
        0x1e7
        0x1e9
        0x1e9
        0x1eb
        0x1eb
        0x1ed
        0x1ed
        0x1ef
        0x1ef
        0x1f0
        0x1f3
        0x1f3
        0x1f3
        0x1f5
        0x1f5
        0x195
        0x1bf
        0x1f9
        0x1f9
        0x1fb
        0x1fb
        0x1fd
        0x1fd
        0x1ff
        0x1ff
    .end array-data

    .line 359
    :array_1
    .array-data 4
        0x201
        0x201
        0x203
        0x203
        0x205
        0x205
        0x207
        0x207
        0x209
        0x209
        0x20b
        0x20b
        0x20d
        0x20d
        0x20f
        0x20f
        0x211
        0x211
        0x213
        0x213
        0x215
        0x215
        0x217
        0x217
        0x219
        0x219
        0x21b
        0x21b
        0x21d
        0x21d
        0x21f
        0x21f
        0x19e
        0x221
        0x223
        0x223
        0x225
        0x225
        0x227
        0x227
        0x229
        0x229
        0x22b
        0x22b
        0x22d
        0x22d
        0x22f
        0x22f
        0x231
        0x231
        0x233
        0x233
        0x234
        0x235
        0x236
        0x237
        0x238
        0x239
        0x23a
        0x23b
        0x23c
        0x23d
        0x23e
        0x23f
        0x240
        0x241
        0x242
        0x243
        0x244
        0x245
        0x246
        0x247
        0x248
        0x249
        0x24a
        0x24b
        0x24c
        0x24d
        0x24e
        0x24f
        0x250
        0x251
        0x252
        0x253
        0x254
        0x255
        0x256
        0x257
        0x258
        0x259
        0x25a
        0x25b
        0x25c
        0x25d
        0x25e
        0x25f
        0x260
        0x261
        0x262
        0x263
        0x264
        0x265
        0x266
        0x267
        0x268
        0x269
        0x26a
        0x26b
        0x26c
        0x26d
        0x26e
        0x26f
        0x270
        0x271
        0x272
        0x273
        0x274
        0x275
        0x276
        0x277
        0x278
        0x279
        0x27a
        0x27b
        0x27c
        0x27d
        0x27e
        0x27f
        0x280
        0x281
        0x282
        0x283
        0x284
        0x285
        0x286
        0x287
        0x288
        0x289
        0x28a
        0x28b
        0x28c
        0x28d
        0x28e
        0x28f
        0x290
        0x291
        0x292
        0x293
        0x294
        0x295
        0x296
        0x297
        0x298
        0x299
        0x29a
        0x29b
        0x29c
        0x29d
        0x29e
        0x29f
        0x2a0
        0x2a1
        0x2a2
        0x2a3
        0x2a4
        0x2a5
        0x2a6
        0x2a7
        0x2a8
        0x2a9
        0x2aa
        0x2ab
        0x2ac
        0x2ad
        0x2ae
        0x2af
        0x2b0
        0x2b1
        0x2b2
        0x2b3
        0x2b4
        0x2b5
        0x2b6
        0x2b7
        0x2b8
        0x2b9
        0x2ba
        0x2bb
        0x2bc
        0x2bd
        0x2be
        0x2bf
        0x2c0
        0x2c1
        0x2c2
        0x2c3
        0x2c4
        0x2c5
        0x2c6
        0x2c7
        0x2c8
        0x2c9
        0x2ca
        0x2cb
        0x2cc
        0x2cd
        0x2ce
        0x2cf
        0x2d0
        0x2d1
        0x2d2
        0x2d3
        0x2d4
        0x2d5
        0x2d6
        0x2d7
        0x2d8
        0x2d9
        0x2da
        0x2db
        0x2dc
        0x2dd
        0x2de
        0x2df
        0x2e0
        0x2e1
        0x2e2
        0x2e3
        0x2e4
        0x2e5
        0x2e6
        0x2e7
        0x2e8
        0x2e9
        0x2ea
        0x2eb
        0x2ec
        0x2ed
        0x2ee
        0x2ef
        0x2f0
        0x2f1
        0x2f2
        0x2f3
        0x2f4
        0x2f5
        0x2f6
        0x2f7
        0x2f8
        0x2f9
        0x2fa
        0x2fb
        0x2fc
        0x2fd
        0x2fe
        0x2ff
    .end array-data

    .line 393
    :array_2
    .array-data 4
        0x300
        0x301
        0x302
        0x303
        0x304
        0x305
        0x306
        0x307
        0x308
        0x309
        0x30a
        0x30b
        0x30c
        0x30d
        0x30e
        0x30f
        0x310
        0x311
        0x312
        0x313
        0x314
        0x315
        0x316
        0x317
        0x318
        0x319
        0x31a
        0x31b
        0x31c
        0x31d
        0x31e
        0x31f
        0x320
        0x321
        0x322
        0x323
        0x324
        0x325
        0x326
        0x327
        0x328
        0x329
        0x32a
        0x32b
        0x32c
        0x32d
        0x32e
        0x32f
        0x330
        0x331
        0x332
        0x333
        0x334
        0x335
        0x336
        0x337
        0x338
        0x339
        0x33a
        0x33b
        0x33c
        0x33d
        0x33e
        0x33f
        0x340
        0x341
        0x342
        0x343
        0x344
        0x3b9
        0x346
        0x347
        0x348
        0x349
        0x34a
        0x34b
        0x34c
        0x34d
        0x34e
        0x34f
        0x350
        0x351
        0x352
        0x353
        0x354
        0x355
        0x356
        0x357
        0x358
        0x359
        0x35a
        0x35b
        0x35c
        0x35d
        0x35e
        0x35f
        0x360
        0x361
        0x362
        0x363
        0x364
        0x365
        0x366
        0x367
        0x368
        0x369
        0x36a
        0x36b
        0x36c
        0x36d
        0x36e
        0x36f
        0x370
        0x371
        0x372
        0x373
        0x374
        0x375
        0x376
        0x377
        0x378
        0x379
        0x37a
        0x37b
        0x37c
        0x37d
        0x37e
        0x37f
        0x380
        0x381
        0x382
        0x383
        0x384
        0x385
        0x3ac
        0x387
        0x3ad
        0x3ae
        0x3af
        0x38b
        0x3cc
        0x38d
        0x3cd
        0x3ce
        0x390
        0x3b1
        0x3b2
        0x3b3
        0x3b4
        0x3b5
        0x3b6
        0x3b7
        0x3b8
        0x3b9
        0x3ba
        0x3bb
        0x3bc
        0x3bd
        0x3be
        0x3bf
        0x3c0
        0x3c1
        0x3a2
        0x3c3
        0x3c4
        0x3c5
        0x3c6
        0x3c7
        0x3c8
        0x3c9
        0x3ca
        0x3cb
        0x3ac
        0x3ad
        0x3ae
        0x3af
        0x3b0
        0x3b1
        0x3b2
        0x3b3
        0x3b4
        0x3b5
        0x3b6
        0x3b7
        0x3b8
        0x3b9
        0x3ba
        0x3bb
        0x3bc
        0x3bd
        0x3be
        0x3bf
        0x3c0
        0x3c1
        0x3c3
        0x3c3
        0x3c4
        0x3c5
        0x3c6
        0x3c7
        0x3c8
        0x3c9
        0x3ca
        0x3cb
        0x3cc
        0x3cd
        0x3ce
        0x3cf
        0x3b2
        0x3b8
        0x3d2
        0x3d3
        0x3d4
        0x3c6
        0x3c0
        0x3d7
        0x3d9
        0x3d9
        0x3db
        0x3db
        0x3dd
        0x3dd
        0x3df
        0x3df
        0x3e1
        0x3e1
        0x3e3
        0x3e3
        0x3e5
        0x3e5
        0x3e7
        0x3e7
        0x3e9
        0x3e9
        0x3eb
        0x3eb
        0x3ed
        0x3ed
        0x3ef
        0x3ef
        0x3ba
        0x3c1
        0x3f2
        0x3f3
        0x3b8
        0x3b5
        0x3f6
        0x3f8
        0x3f8
        0x3f2
        0x3fb
        0x3fb
        0x3fc
        0x3fd
        0x3fe
        0x3ff
    .end array-data

    .line 427
    :array_3
    .array-data 4
        0x450
        0x451
        0x452
        0x453
        0x454
        0x455
        0x456
        0x457
        0x458
        0x459
        0x45a
        0x45b
        0x45c
        0x45d
        0x45e
        0x45f
        0x430
        0x431
        0x432
        0x433
        0x434
        0x435
        0x436
        0x437
        0x438
        0x439
        0x43a
        0x43b
        0x43c
        0x43d
        0x43e
        0x43f
        0x440
        0x441
        0x442
        0x443
        0x444
        0x445
        0x446
        0x447
        0x448
        0x449
        0x44a
        0x44b
        0x44c
        0x44d
        0x44e
        0x44f
        0x430
        0x431
        0x432
        0x433
        0x434
        0x435
        0x436
        0x437
        0x438
        0x439
        0x43a
        0x43b
        0x43c
        0x43d
        0x43e
        0x43f
        0x440
        0x441
        0x442
        0x443
        0x444
        0x445
        0x446
        0x447
        0x448
        0x449
        0x44a
        0x44b
        0x44c
        0x44d
        0x44e
        0x44f
        0x450
        0x451
        0x452
        0x453
        0x454
        0x455
        0x456
        0x457
        0x458
        0x459
        0x45a
        0x45b
        0x45c
        0x45d
        0x45e
        0x45f
        0x461
        0x461
        0x463
        0x463
        0x465
        0x465
        0x467
        0x467
        0x469
        0x469
        0x46b
        0x46b
        0x46d
        0x46d
        0x46f
        0x46f
        0x471
        0x471
        0x473
        0x473
        0x475
        0x475
        0x477
        0x477
        0x479
        0x479
        0x47b
        0x47b
        0x47d
        0x47d
        0x47f
        0x47f
        0x481
        0x481
        0x482
        0x483
        0x484
        0x485
        0x486
        0x487
        0x488
        0x489
        0x48b
        0x48b
        0x48d
        0x48d
        0x48f
        0x48f
        0x491
        0x491
        0x493
        0x493
        0x495
        0x495
        0x497
        0x497
        0x499
        0x499
        0x49b
        0x49b
        0x49d
        0x49d
        0x49f
        0x49f
        0x4a1
        0x4a1
        0x4a3
        0x4a3
        0x4a5
        0x4a5
        0x4a7
        0x4a7
        0x4a9
        0x4a9
        0x4ab
        0x4ab
        0x4ad
        0x4ad
        0x4af
        0x4af
        0x4b1
        0x4b1
        0x4b3
        0x4b3
        0x4b5
        0x4b5
        0x4b7
        0x4b7
        0x4b9
        0x4b9
        0x4bb
        0x4bb
        0x4bd
        0x4bd
        0x4bf
        0x4bf
        0x4c0
        0x4c2
        0x4c2
        0x4c4
        0x4c4
        0x4c6
        0x4c6
        0x4c8
        0x4c8
        0x4ca
        0x4ca
        0x4cc
        0x4cc
        0x4ce
        0x4ce
        0x4cf
        0x4d1
        0x4d1
        0x4d3
        0x4d3
        0x4d5
        0x4d5
        0x4d7
        0x4d7
        0x4d9
        0x4d9
        0x4db
        0x4db
        0x4dd
        0x4dd
        0x4df
        0x4df
        0x4e1
        0x4e1
        0x4e3
        0x4e3
        0x4e5
        0x4e5
        0x4e7
        0x4e7
        0x4e9
        0x4e9
        0x4eb
        0x4eb
        0x4ed
        0x4ed
        0x4ef
        0x4ef
        0x4f1
        0x4f1
        0x4f3
        0x4f3
        0x4f5
        0x4f5
        0x4f6
        0x4f7
        0x4f9
        0x4f9
        0x4fa
        0x4fb
        0x4fc
        0x4fd
        0x4fe
        0x4ff
    .end array-data

    .line 461
    :array_4
    .array-data 4
        0x501
        0x501
        0x503
        0x503
        0x505
        0x505
        0x507
        0x507
        0x509
        0x509
        0x50b
        0x50b
        0x50d
        0x50d
        0x50f
        0x50f
        0x510
        0x511
        0x512
        0x513
        0x514
        0x515
        0x516
        0x517
        0x518
        0x519
        0x51a
        0x51b
        0x51c
        0x51d
        0x51e
        0x51f
        0x520
        0x521
        0x522
        0x523
        0x524
        0x525
        0x526
        0x527
        0x528
        0x529
        0x52a
        0x52b
        0x52c
        0x52d
        0x52e
        0x52f
        0x530
        0x561
        0x562
        0x563
        0x564
        0x565
        0x566
        0x567
        0x568
        0x569
        0x56a
        0x56b
        0x56c
        0x56d
        0x56e
        0x56f
        0x570
        0x571
        0x572
        0x573
        0x574
        0x575
        0x576
        0x577
        0x578
        0x579
        0x57a
        0x57b
        0x57c
        0x57d
        0x57e
        0x57f
        0x580
        0x581
        0x582
        0x583
        0x584
        0x585
        0x586
        0x557
        0x558
        0x559
        0x55a
        0x55b
        0x55c
        0x55d
        0x55e
        0x55f
        0x560
        0x561
        0x562
        0x563
        0x564
        0x565
        0x566
        0x567
        0x568
        0x569
        0x56a
        0x56b
        0x56c
        0x56d
        0x56e
        0x56f
        0x570
        0x571
        0x572
        0x573
        0x574
        0x575
        0x576
        0x577
        0x578
        0x579
        0x57a
        0x57b
        0x57c
        0x57d
        0x57e
        0x57f
        0x580
        0x581
        0x582
        0x583
        0x584
        0x585
        0x586
        0x587
        0x588
        0x589
        0x58a
        0x58b
        0x58c
        0x58d
        0x58e
        0x58f
        0x590
        0x591
        0x592
        0x593    # 2.0E-42f
        0x594
        0x595
        0x596
        0x597
        0x598
        0x599
        0x59a
        0x59b
        0x59c
        0x59d
        0x59e
        0x59f
        0x5a0
        0x5a1
        0x5a2
        0x5a3
        0x5a4
        0x5a5
        0x5a6
        0x5a7
        0x5a8
        0x5a9
        0x5aa
        0x5ab
        0x5ac
        0x5ad
        0x5ae
        0x5af
        0x5b0
        0x5b1
        0x5b2
        0x5b3
        0x5b4
        0x5b5
        0x5b6
        0x5b7
        0x5b8
        0x5b9
        0x5ba
        0x5bb
        0x5bc
        0x5bd
        0x5be
        0x5bf
        0x5c0
        0x5c1
        0x5c2
        0x5c3
        0x5c4
        0x5c5
        0x5c6
        0x5c7
        0x5c8
        0x5c9
        0x5ca
        0x5cb
        0x5cc
        0x5cd
        0x5ce
        0x5cf
        0x5d0
        0x5d1
        0x5d2
        0x5d3
        0x5d4
        0x5d5
        0x5d6
        0x5d7
        0x5d8
        0x5d9
        0x5da
        0x5db
        0x5dc
        0x5dd
        0x5de
        0x5df
        0x5e0
        0x5e1
        0x5e2
        0x5e3
        0x5e4
        0x5e5
        0x5e6
        0x5e7
        0x5e8
        0x5e9
        0x5ea
        0x5eb
        0x5ec
        0x5ed
        0x5ee
        0x5ef
        0x5f0
        0x5f1
        0x5f2
        0x5f3
        0x5f4
        0x5f5
        0x5f6
        0x5f7
        0x5f8
        0x5f9
        0x5fa
        0x5fb
        0x5fc
        0x5fd
        0x5fe
        0x5ff
    .end array-data

    .line 495
    :array_5
    .array-data 4
        0x1e01
        0x1e01
        0x1e03
        0x1e03
        0x1e05
        0x1e05
        0x1e07
        0x1e07
        0x1e09
        0x1e09
        0x1e0b
        0x1e0b
        0x1e0d
        0x1e0d
        0x1e0f
        0x1e0f
        0x1e11
        0x1e11
        0x1e13
        0x1e13
        0x1e15
        0x1e15
        0x1e17
        0x1e17
        0x1e19
        0x1e19
        0x1e1b
        0x1e1b
        0x1e1d
        0x1e1d
        0x1e1f
        0x1e1f
        0x1e21
        0x1e21
        0x1e23
        0x1e23
        0x1e25
        0x1e25
        0x1e27
        0x1e27
        0x1e29
        0x1e29
        0x1e2b
        0x1e2b
        0x1e2d
        0x1e2d
        0x1e2f
        0x1e2f
        0x1e31
        0x1e31
        0x1e33
        0x1e33
        0x1e35
        0x1e35
        0x1e37
        0x1e37
        0x1e39
        0x1e39
        0x1e3b
        0x1e3b
        0x1e3d
        0x1e3d
        0x1e3f
        0x1e3f
        0x1e41
        0x1e41
        0x1e43
        0x1e43
        0x1e45
        0x1e45
        0x1e47
        0x1e47
        0x1e49
        0x1e49
        0x1e4b
        0x1e4b
        0x1e4d
        0x1e4d
        0x1e4f
        0x1e4f
        0x1e51
        0x1e51
        0x1e53
        0x1e53
        0x1e55
        0x1e55
        0x1e57
        0x1e57
        0x1e59
        0x1e59
        0x1e5b
        0x1e5b
        0x1e5d
        0x1e5d
        0x1e5f
        0x1e5f
        0x1e61
        0x1e61
        0x1e63
        0x1e63
        0x1e65
        0x1e65
        0x1e67
        0x1e67
        0x1e69
        0x1e69
        0x1e6b
        0x1e6b
        0x1e6d
        0x1e6d
        0x1e6f
        0x1e6f
        0x1e71
        0x1e71
        0x1e73
        0x1e73
        0x1e75
        0x1e75
        0x1e77
        0x1e77
        0x1e79
        0x1e79
        0x1e7b
        0x1e7b
        0x1e7d
        0x1e7d
        0x1e7f
        0x1e7f
        0x1e81
        0x1e81
        0x1e83
        0x1e83
        0x1e85
        0x1e85
        0x1e87
        0x1e87
        0x1e89
        0x1e89
        0x1e8b
        0x1e8b
        0x1e8d
        0x1e8d
        0x1e8f
        0x1e8f
        0x1e91
        0x1e91
        0x1e93
        0x1e93
        0x1e95
        0x1e95
        0x1e96
        0x1e97
        0x1e98
        0x1e99
        0x1e9a
        0x1e61
        0x1e9c
        0x1e9d
        0x1e9e
        0x1e9f
        0x1ea1
        0x1ea1
        0x1ea3
        0x1ea3
        0x1ea5
        0x1ea5
        0x1ea7
        0x1ea7
        0x1ea9
        0x1ea9
        0x1eab
        0x1eab
        0x1ead
        0x1ead
        0x1eaf
        0x1eaf
        0x1eb1
        0x1eb1
        0x1eb3
        0x1eb3
        0x1eb5
        0x1eb5
        0x1eb7
        0x1eb7
        0x1eb9
        0x1eb9
        0x1ebb
        0x1ebb
        0x1ebd
        0x1ebd
        0x1ebf
        0x1ebf
        0x1ec1
        0x1ec1
        0x1ec3
        0x1ec3
        0x1ec5
        0x1ec5
        0x1ec7
        0x1ec7
        0x1ec9
        0x1ec9
        0x1ecb
        0x1ecb
        0x1ecd
        0x1ecd
        0x1ecf
        0x1ecf
        0x1ed1
        0x1ed1
        0x1ed3
        0x1ed3
        0x1ed5
        0x1ed5
        0x1ed7
        0x1ed7
        0x1ed9
        0x1ed9
        0x1edb
        0x1edb
        0x1edd
        0x1edd
        0x1edf
        0x1edf
        0x1ee1
        0x1ee1
        0x1ee3
        0x1ee3
        0x1ee5
        0x1ee5
        0x1ee7
        0x1ee7
        0x1ee9
        0x1ee9
        0x1eeb
        0x1eeb
        0x1eed
        0x1eed
        0x1eef
        0x1eef
        0x1ef1
        0x1ef1
        0x1ef3
        0x1ef3
        0x1ef5
        0x1ef5
        0x1ef7
        0x1ef7
        0x1ef9
        0x1ef9
        0x1efa
        0x1efb
        0x1efc
        0x1efd
        0x1efe
        0x1eff
    .end array-data

    .line 529
    :array_6
    .array-data 4
        0x1f00
        0x1f01
        0x1f02
        0x1f03
        0x1f04
        0x1f05
        0x1f06
        0x1f07
        0x1f00
        0x1f01
        0x1f02
        0x1f03
        0x1f04
        0x1f05
        0x1f06
        0x1f07
        0x1f10
        0x1f11
        0x1f12
        0x1f13
        0x1f14
        0x1f15
        0x1f16
        0x1f17
        0x1f10
        0x1f11
        0x1f12
        0x1f13
        0x1f14
        0x1f15
        0x1f1e
        0x1f1f
        0x1f20
        0x1f21
        0x1f22
        0x1f23
        0x1f24
        0x1f25
        0x1f26
        0x1f27
        0x1f20
        0x1f21
        0x1f22
        0x1f23
        0x1f24
        0x1f25
        0x1f26
        0x1f27
        0x1f30
        0x1f31
        0x1f32
        0x1f33
        0x1f34
        0x1f35
        0x1f36
        0x1f37
        0x1f30
        0x1f31
        0x1f32
        0x1f33
        0x1f34
        0x1f35
        0x1f36
        0x1f37
        0x1f40
        0x1f41
        0x1f42
        0x1f43
        0x1f44
        0x1f45
        0x1f46
        0x1f47
        0x1f40
        0x1f41
        0x1f42
        0x1f43
        0x1f44
        0x1f45
        0x1f4e
        0x1f4f
        0x1f50
        0x1f51
        0x1f52
        0x1f53
        0x1f54
        0x1f55
        0x1f56
        0x1f57
        0x1f58
        0x1f51
        0x1f5a
        0x1f53
        0x1f5c
        0x1f55
        0x1f5e
        0x1f57
        0x1f60
        0x1f61
        0x1f62
        0x1f63
        0x1f64
        0x1f65
        0x1f66
        0x1f67
        0x1f60
        0x1f61
        0x1f62
        0x1f63
        0x1f64
        0x1f65
        0x1f66
        0x1f67
        0x1f70
        0x1f71
        0x1f72
        0x1f73
        0x1f74
        0x1f75
        0x1f76
        0x1f77
        0x1f78
        0x1f79
        0x1f7a
        0x1f7b
        0x1f7c
        0x1f7d
        0x1f7e
        0x1f7f
        0x1f80
        0x1f81
        0x1f82
        0x1f83
        0x1f84
        0x1f85
        0x1f86
        0x1f87
        0x1f80
        0x1f81
        0x1f82
        0x1f83
        0x1f84
        0x1f85
        0x1f86
        0x1f87
        0x1f90
        0x1f91
        0x1f92
        0x1f93
        0x1f94
        0x1f95
        0x1f96
        0x1f97
        0x1f90
        0x1f91
        0x1f92
        0x1f93
        0x1f94
        0x1f95
        0x1f96
        0x1f97
        0x1fa0
        0x1fa1
        0x1fa2
        0x1fa3
        0x1fa4
        0x1fa5
        0x1fa6
        0x1fa7
        0x1fa0
        0x1fa1
        0x1fa2
        0x1fa3
        0x1fa4
        0x1fa5
        0x1fa6
        0x1fa7
        0x1fb0
        0x1fb1
        0x1fb2
        0x1fb3
        0x1fb4
        0x1fb5
        0x1fb6
        0x1fb7
        0x1fb0
        0x1fb1
        0x1f70
        0x1f71
        0x1fb3
        0x1fbd
        0x3b9
        0x1fbf
        0x1fc0
        0x1fc1
        0x1fc2
        0x1fc3
        0x1fc4
        0x1fc5
        0x1fc6
        0x1fc7
        0x1f72
        0x1f73
        0x1f74
        0x1f75
        0x1fc3
        0x1fcd
        0x1fce
        0x1fcf
        0x1fd0
        0x1fd1
        0x1fd2
        0x1fd3
        0x1fd4
        0x1fd5
        0x1fd6
        0x1fd7
        0x1fd0
        0x1fd1
        0x1f76
        0x1f77
        0x1fdc
        0x1fdd
        0x1fde
        0x1fdf
        0x1fe0
        0x1fe1
        0x1fe2
        0x1fe3
        0x1fe4
        0x1fe5
        0x1fe6
        0x1fe7
        0x1fe0
        0x1fe1
        0x1f7a
        0x1f7b
        0x1fe5
        0x1fed
        0x1fee
        0x1fef
        0x1ff0
        0x1ff1
        0x1ff2
        0x1ff3
        0x1ff4
        0x1ff5
        0x1ff6
        0x1ff7
        0x1f78
        0x1f79
        0x1f7c
        0x1f7d
        0x1ff3
        0x1ffd
        0x1ffe
        0x1fff
    .end array-data

    .line 563
    :array_7
    .array-data 4
        0x2100
        0x2101
        0x2102
        0x2103
        0x2104
        0x2105
        0x2106
        0x2107
        0x2108
        0x2109
        0x210a
        0x210b
        0x210c
        0x210d
        0x210e
        0x210f
        0x2110
        0x2111
        0x2112
        0x2113
        0x2114
        0x2115
        0x2116
        0x2117
        0x2118
        0x2119
        0x211a
        0x211b
        0x211c
        0x211d
        0x211e
        0x211f
        0x2120
        0x2121
        0x2122
        0x2123
        0x2124
        0x2125
        0x3c9
        0x2127
        0x2128
        0x2129
        0x6b
        0xe5
        0x212c
        0x212d
        0x212e
        0x212f
        0x2130
        0x2131
        0x2132
        0x2133
        0x2134
        0x2135
        0x2136
        0x2137
        0x2138
        0x2139
        0x213a
        0x213b
        0x213c
        0x213d
        0x213e
        0x213f
        0x2140
        0x2141
        0x2142
        0x2143
        0x2144
        0x2145
        0x2146
        0x2147
        0x2148
        0x2149
        0x214a
        0x214b
        0x214c
        0x214d
        0x214e
        0x214f
        0x2150
        0x2151
        0x2152
        0x2153
        0x2154
        0x2155
        0x2156
        0x2157
        0x2158
        0x2159
        0x215a
        0x215b
        0x215c
        0x215d
        0x215e
        0x215f
        0x2170
        0x2171
        0x2172
        0x2173
        0x2174
        0x2175
        0x2176
        0x2177
        0x2178
        0x2179
        0x217a
        0x217b
        0x217c
        0x217d
        0x217e
        0x217f
        0x2170
        0x2171
        0x2172
        0x2173
        0x2174
        0x2175
        0x2176
        0x2177
        0x2178
        0x2179
        0x217a
        0x217b
        0x217c
        0x217d
        0x217e
        0x217f
        0x2180
        0x2181
        0x2182
        0x2183
        0x2184
        0x2185
        0x2186
        0x2187
        0x2188
        0x2189
        0x218a
        0x218b
        0x218c
        0x218d
        0x218e
        0x218f
        0x2190
        0x2191
        0x2192
        0x2193
        0x2194
        0x2195
        0x2196
        0x2197
        0x2198
        0x2199
        0x219a
        0x219b
        0x219c
        0x219d
        0x219e
        0x219f
        0x21a0
        0x21a1
        0x21a2
        0x21a3
        0x21a4
        0x21a5
        0x21a6
        0x21a7
        0x21a8
        0x21a9
        0x21aa
        0x21ab
        0x21ac
        0x21ad
        0x21ae
        0x21af
        0x21b0
        0x21b1
        0x21b2
        0x21b3
        0x21b4
        0x21b5
        0x21b6
        0x21b7
        0x21b8
        0x21b9
        0x21ba
        0x21bb
        0x21bc
        0x21bd
        0x21be
        0x21bf
        0x21c0
        0x21c1
        0x21c2
        0x21c3
        0x21c4
        0x21c5
        0x21c6
        0x21c7
        0x21c8
        0x21c9
        0x21ca
        0x21cb
        0x21cc
        0x21cd
        0x21ce
        0x21cf
        0x21d0
        0x21d1
        0x21d2
        0x21d3
        0x21d4
        0x21d5
        0x21d6
        0x21d7
        0x21d8
        0x21d9
        0x21da
        0x21db
        0x21dc
        0x21dd
        0x21de
        0x21df
        0x21e0
        0x21e1
        0x21e2
        0x21e3
        0x21e4
        0x21e5
        0x21e6
        0x21e7
        0x21e8
        0x21e9
        0x21ea
        0x21eb
        0x21ec
        0x21ed
        0x21ee
        0x21ef
        0x21f0
        0x21f1
        0x21f2
        0x21f3
        0x21f4
        0x21f5
        0x21f6
        0x21f7
        0x21f8
        0x21f9
        0x21fa
        0x21fb
        0x21fc
        0x21fd
        0x21fe
        0x21ff
    .end array-data

    .line 597
    :array_8
    .array-data 4
        0x2400
        0x2401
        0x2402
        0x2403
        0x2404
        0x2405
        0x2406
        0x2407
        0x2408
        0x2409
        0x240a
        0x240b
        0x240c
        0x240d
        0x240e
        0x240f
        0x2410
        0x2411
        0x2412
        0x2413
        0x2414
        0x2415
        0x2416
        0x2417
        0x2418
        0x2419
        0x241a
        0x241b
        0x241c
        0x241d
        0x241e
        0x241f
        0x2420
        0x2421
        0x2422
        0x2423
        0x2424
        0x2425
        0x2426
        0x2427
        0x2428
        0x2429
        0x242a
        0x242b
        0x242c
        0x242d
        0x242e
        0x242f
        0x2430
        0x2431
        0x2432
        0x2433
        0x2434
        0x2435
        0x2436
        0x2437
        0x2438
        0x2439
        0x243a
        0x243b
        0x243c
        0x243d
        0x243e
        0x243f
        0x2440
        0x2441
        0x2442
        0x2443
        0x2444
        0x2445
        0x2446
        0x2447
        0x2448
        0x2449
        0x244a
        0x244b
        0x244c
        0x244d
        0x244e
        0x244f
        0x2450
        0x2451
        0x2452
        0x2453
        0x2454
        0x2455
        0x2456
        0x2457
        0x2458
        0x2459
        0x245a
        0x245b
        0x245c
        0x245d
        0x245e
        0x245f
        0x2460
        0x2461
        0x2462
        0x2463
        0x2464
        0x2465
        0x2466
        0x2467
        0x2468
        0x2469
        0x246a
        0x246b
        0x246c
        0x246d
        0x246e
        0x246f
        0x2470
        0x2471
        0x2472
        0x2473
        0x2474
        0x2475
        0x2476
        0x2477
        0x2478
        0x2479
        0x247a
        0x247b
        0x247c
        0x247d
        0x247e
        0x247f
        0x2480
        0x2481
        0x2482
        0x2483
        0x2484
        0x2485
        0x2486
        0x2487
        0x2488
        0x2489
        0x248a
        0x248b
        0x248c
        0x248d
        0x248e
        0x248f
        0x2490
        0x2491
        0x2492
        0x2493
        0x2494
        0x2495
        0x2496
        0x2497
        0x2498
        0x2499
        0x249a
        0x249b
        0x249c
        0x249d
        0x249e
        0x249f
        0x24a0
        0x24a1
        0x24a2
        0x24a3
        0x24a4
        0x24a5
        0x24a6
        0x24a7
        0x24a8
        0x24a9
        0x24aa
        0x24ab
        0x24ac
        0x24ad
        0x24ae
        0x24af
        0x24b0
        0x24b1
        0x24b2
        0x24b3
        0x24b4
        0x24b5
        0x24d0
        0x24d1
        0x24d2
        0x24d3
        0x24d4
        0x24d5
        0x24d6
        0x24d7
        0x24d8
        0x24d9
        0x24da
        0x24db
        0x24dc
        0x24dd
        0x24de
        0x24df
        0x24e0
        0x24e1
        0x24e2
        0x24e3
        0x24e4
        0x24e5
        0x24e6
        0x24e7
        0x24e8
        0x24e9
        0x24d0
        0x24d1
        0x24d2
        0x24d3
        0x24d4
        0x24d5
        0x24d6
        0x24d7
        0x24d8
        0x24d9
        0x24da
        0x24db
        0x24dc
        0x24dd
        0x24de
        0x24df
        0x24e0
        0x24e1
        0x24e2
        0x24e3
        0x24e4
        0x24e5
        0x24e6
        0x24e7
        0x24e8
        0x24e9
        0x24ea
        0x24eb
        0x24ec
        0x24ed
        0x24ee
        0x24ef
        0x24f0
        0x24f1
        0x24f2
        0x24f3
        0x24f4
        0x24f5
        0x24f6
        0x24f7
        0x24f8
        0x24f9
        0x24fa
        0x24fb
        0x24fc
        0x24fd
        0x24fe
        0x24ff
    .end array-data

    .line 631
    :array_9
    .array-data 4
        0xff00
        0xff01
        0xff02
        0xff03
        0xff04
        0xff05
        0xff06
        0xff07
        0xff08
        0xff09
        0xff0a
        0xff0b
        0xff0c
        0xff0d
        0xff0e
        0xff0f
        0xff10
        0xff11
        0xff12
        0xff13
        0xff14
        0xff15
        0xff16
        0xff17
        0xff18
        0xff19
        0xff1a
        0xff1b
        0xff1c
        0xff1d
        0xff1e
        0xff1f
        0xff20
        0xff41
        0xff42
        0xff43
        0xff44
        0xff45
        0xff46
        0xff47
        0xff48
        0xff49
        0xff4a
        0xff4b
        0xff4c
        0xff4d
        0xff4e
        0xff4f
        0xff50
        0xff51
        0xff52
        0xff53
        0xff54
        0xff55
        0xff56
        0xff57
        0xff58
        0xff59
        0xff5a
        0xff3b
        0xff3c
        0xff3d
        0xff3e
        0xff3f
        0xff40
        0xff41
        0xff42
        0xff43
        0xff44
        0xff45
        0xff46
        0xff47
        0xff48
        0xff49
        0xff4a
        0xff4b
        0xff4c
        0xff4d
        0xff4e
        0xff4f
        0xff50
        0xff51
        0xff52
        0xff53
        0xff54
        0xff55
        0xff56
        0xff57
        0xff58
        0xff59
        0xff5a
        0xff5b
        0xff5c
        0xff5d
        0xff5e
        0xff5f
        0xff60
        0xff61
        0xff62
        0xff63
        0xff64
        0xff65
        0xff66
        0xff67
        0xff68
        0xff69
        0xff6a
        0xff6b
        0xff6c
        0xff6d
        0xff6e
        0xff6f
        0xff70
        0xff71
        0xff72
        0xff73
        0xff74
        0xff75
        0xff76
        0xff77
        0xff78
        0xff79
        0xff7a
        0xff7b
        0xff7c
        0xff7d
        0xff7e
        0xff7f
        0xff80
        0xff81
        0xff82
        0xff83
        0xff84
        0xff85
        0xff86
        0xff87
        0xff88
        0xff89
        0xff8a
        0xff8b
        0xff8c
        0xff8d
        0xff8e
        0xff8f
        0xff90
        0xff91
        0xff92
        0xff93
        0xff94
        0xff95
        0xff96
        0xff97
        0xff98
        0xff99
        0xff9a
        0xff9b
        0xff9c
        0xff9d
        0xff9e
        0xff9f
        0xffa0
        0xffa1
        0xffa2
        0xffa3
        0xffa4
        0xffa5
        0xffa6
        0xffa7
        0xffa8
        0xffa9
        0xffaa
        0xffab
        0xffac
        0xffad
        0xffae
        0xffaf
        0xffb0
        0xffb1
        0xffb2
        0xffb3
        0xffb4
        0xffb5
        0xffb6
        0xffb7
        0xffb8
        0xffb9
        0xffba
        0xffbb
        0xffbc
        0xffbd
        0xffbe
        0xffbf
        0xffc0
        0xffc1
        0xffc2
        0xffc3
        0xffc4
        0xffc5
        0xffc6
        0xffc7
        0xffc8
        0xffc9
        0xffca
        0xffcb
        0xffcc
        0xffcd
        0xffce
        0xffcf
        0xffd0
        0xffd1
        0xffd2
        0xffd3
        0xffd4
        0xffd5
        0xffd6
        0xffd7
        0xffd8
        0xffd9
        0xffda
        0xffdb
        0xffdc
        0xffdd
        0xffde
        0xffdf
        0xffe0
        0xffe1
        0xffe2
        0xffe3
        0xffe4
        0xffe5
        0xffe6
        0xffe7
        0xffe8
        0xffe9
        0xffea
        0xffeb
        0xffec
        0xffed
        0xffee
        0xffef
        0xfff0
        0xfff1
        0xfff2
        0xfff3
        0xfff4
        0xfff5
        0xfff6
        0xfff7
        0xfff8
        0xfff9
        0xfffa
        0xfffb
        0xfffc
        0xfffd
        0xfffe
        0xffff
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getType(I)C
    .locals 4
    .param p0, "c"    # I

    .prologue
    .line 928
    const v2, 0xffff

    if-le p0, v2, :cond_1

    .line 929
    const/16 v1, 0x58

    .line 936
    .local v1, "type":C
    :cond_0
    :goto_0
    return v1

    .line 931
    .end local v1    # "type":C
    :cond_1
    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v0, v2, 0xff

    .line 932
    .local v0, "i":I
    sget-object v2, Lcom/cerience/reader/pdf/UnicodeTypeTable;->typeTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    aget-object v2, v2, v0

    iget-char v1, v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;->type:C

    .restart local v1    # "type":C
    const/16 v2, 0x58

    if-ne v1, v2, :cond_0

    .line 933
    sget-object v2, Lcom/cerience/reader/pdf/UnicodeTypeTable;->typeTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;

    aget-object v2, v2, v0

    iget-object v2, v2, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeMapTableEntry;->vector:Ljava/lang/String;

    and-int/lit16 v3, p0, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    goto :goto_0
.end method

.method static toUpper(I)I
    .locals 3
    .param p0, "c"    # I

    .prologue
    .line 950
    const v1, 0xffff

    if-le p0, v1, :cond_1

    .line 957
    .end local p0    # "c":I
    :cond_0
    :goto_0
    return p0

    .line 953
    .restart local p0    # "c":I
    :cond_1
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v0, v1, 0xff

    .line 954
    .local v0, "i":I
    sget-object v1, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    .line 955
    sget-object v1, Lcom/cerience/reader/pdf/UnicodeTypeTable;->caseTable:[Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/cerience/reader/pdf/UnicodeTypeTable$UnicodeCaseTableVector;->codes:[I

    and-int/lit16 v2, p0, 0xff

    aget p0, v1, v2

    goto :goto_0
.end method

.method static typeL(I)Z
    .locals 2
    .param p0, "c"    # I

    .prologue
    .line 940
    invoke-static {p0}, Lcom/cerience/reader/pdf/UnicodeTypeTable;->getType(I)C

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static typeR(I)Z
    .locals 2
    .param p0, "c"    # I

    .prologue
    .line 944
    invoke-static {p0}, Lcom/cerience/reader/pdf/UnicodeTypeTable;->getType(I)C

    move-result v0

    const/16 v1, 0x52

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
