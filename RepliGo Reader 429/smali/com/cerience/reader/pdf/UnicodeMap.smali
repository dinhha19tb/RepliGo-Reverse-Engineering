.class abstract Lcom/cerience/reader/pdf/UnicodeMap;
.super Ljava/lang/Object;
.source "UnicodeMap.java"


# instance fields
.field private encodingName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "encodingNameA"    # Ljava/lang/String;

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/cerience/reader/pdf/UnicodeMap;->encodingName:Ljava/lang/String;

    .line 23
    return-void
.end method


# virtual methods
.method getEncodingName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/cerience/reader/pdf/UnicodeMap;->encodingName:Ljava/lang/String;

    return-object v0
.end method

.method abstract isUnicode()Z
.end method

.method abstract mapUnicode(I)[B
.end method

.method match(Ljava/lang/String;)Z
    .locals 1
    .param p1, "encodingNameA"    # Ljava/lang/String;

    .prologue
    .line 32
    iget-object v0, p0, Lcom/cerience/reader/pdf/UnicodeMap;->encodingName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
