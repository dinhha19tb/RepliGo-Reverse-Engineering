.class Lcom/cerience/reader/pdf/EOFStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "EOFStream.java"


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 0
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 26
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 27
    return-void
.end method


# virtual methods
.method getChar()I
    .locals 1

    .prologue
    .line 40
    const/4 v0, -0x1

    return v0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    .line 54
    const/4 v0, 0x0

    return-object v0
.end method

.method isBinary(Z)Z
    .locals 1
    .param p1, "last"    # Z

    .prologue
    .line 61
    const/4 v0, 0x0

    return v0
.end method

.method lookChar()I
    .locals 1

    .prologue
    .line 47
    const/4 v0, -0x1

    return v0
.end method

.method public reset()V
    .locals 0

    .prologue
    .line 34
    return-void
.end method
