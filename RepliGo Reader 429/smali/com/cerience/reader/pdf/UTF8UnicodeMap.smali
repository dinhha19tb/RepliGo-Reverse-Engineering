.class Lcom/cerience/reader/pdf/UTF8UnicodeMap;
.super Lcom/cerience/reader/pdf/UnicodeMap;
.source "UTF8UnicodeMap.java"


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 22
    const-string v0, "UTF-8"

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/UnicodeMap;-><init>(Ljava/lang/String;)V

    .line 23
    return-void
.end method


# virtual methods
.method isUnicode()Z
    .locals 1

    .prologue
    .line 26
    const/4 v0, 0x1

    return v0
.end method

.method mapUnicode(I)[B
    .locals 6
    .param p1, "u"    # I

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 36
    const/16 v1, 0x7f

    if-gt p1, v1, :cond_0

    .line 37
    new-array v0, v3, [B

    .line 38
    .local v0, "buf":[B
    int-to-byte v1, p1

    aput-byte v1, v0, v2

    .line 57
    .end local v0    # "buf":[B
    :goto_0
    return-object v0

    .line 39
    :cond_0
    const/16 v1, 0x7ff

    if-gt p1, v1, :cond_1

    .line 40
    new-array v0, v4, [B

    .line 41
    .restart local v0    # "buf":[B
    shr-int/lit8 v1, p1, 0x6

    add-int/lit16 v1, v1, 0xc0

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    .line 42
    and-int/lit8 v1, p1, 0x3f

    add-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    goto :goto_0

    .line 43
    .end local v0    # "buf":[B
    :cond_1
    const v1, 0xffff

    if-gt p1, v1, :cond_2

    .line 44
    new-array v0, v5, [B

    .line 45
    .restart local v0    # "buf":[B
    shr-int/lit8 v1, p1, 0xc

    add-int/lit16 v1, v1, 0xe0

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    .line 46
    shr-int/lit8 v1, p1, 0x6

    and-int/lit8 v1, v1, 0x3f

    add-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    .line 47
    and-int/lit8 v1, p1, 0x3f

    add-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    aput-byte v1, v0, v4

    goto :goto_0

    .line 48
    .end local v0    # "buf":[B
    :cond_2
    const v1, 0x10ffff

    if-gt p1, v1, :cond_3

    .line 49
    const/4 v1, 0x4

    new-array v0, v1, [B

    .line 50
    .restart local v0    # "buf":[B
    shr-int/lit8 v1, p1, 0x12

    add-int/lit16 v1, v1, 0xf0

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    .line 51
    shr-int/lit8 v1, p1, 0xc

    and-int/lit8 v1, v1, 0x3f

    add-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    aput-byte v1, v0, v3

    .line 52
    shr-int/lit8 v1, p1, 0x6

    and-int/lit8 v1, v1, 0x3f

    add-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    aput-byte v1, v0, v4

    .line 53
    and-int/lit8 v1, p1, 0x3f

    add-int/lit16 v1, v1, 0x80

    int-to-byte v1, v1

    aput-byte v1, v0, v5

    goto :goto_0

    .line 55
    .end local v0    # "buf":[B
    :cond_3
    new-array v0, v2, [B

    goto :goto_0
.end method
