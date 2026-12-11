.class Lcom/cerience/reader/pdf/UCS2UnicodeMap;
.super Lcom/cerience/reader/pdf/UnicodeMap;
.source "UCS2UnicodeMap.java"


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 22
    const-string v0, "UCS-2"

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
    .locals 3
    .param p1, "u"    # I

    .prologue
    .line 36
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 37
    .local v0, "buf":[B
    const/4 v1, 0x0

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 38
    const/4 v1, 0x1

    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 39
    return-object v0
.end method
