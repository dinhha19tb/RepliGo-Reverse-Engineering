.class Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;
.super Ljava/lang/Object;
.source "CharCodeToUnicodeCache.java"


# instance fields
.field cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

.field size:I


# direct methods
.method constructor <init>(I)V
    .locals 2
    .param p1, "sizeA"    # I

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->size:I

    .line 27
    iget v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->size:I

    new-array v0, v0, [Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iput-object v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 28
    iget-object v0, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 29
    return-void
.end method


# virtual methods
.method add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    .locals 4
    .param p1, "ctu"    # Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .prologue
    .line 57
    iget v1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->size:I

    add-int/lit8 v0, v1, -0x1

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 60
    iget-object v1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 61
    return-void

    .line 58
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iget-object v2, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    add-int/lit8 v3, v0, -0x1

    aget-object v2, v2, v3

    aput-object v2, v1, v0

    .line 57
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method getCharCodeToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 7
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    const/4 v6, 0x0

    .line 35
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aget-object v3, v3, v6

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aget-object v3, v3, v6

    invoke-virtual {v3, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->match(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 36
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aget-object v0, v3, v6

    .line 48
    :goto_0
    return-object v0

    .line 38
    :cond_0
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_1
    iget v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->size:I

    if-lt v1, v3, :cond_1

    .line 48
    const/4 v0, 0x0

    goto :goto_0

    .line 39
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aget-object v3, v3, v1

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->match(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 40
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aget-object v0, v3, v1

    .line 41
    .local v0, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    move v2, v1

    .local v2, "j":I
    :goto_2
    const/4 v3, 0x1

    if-ge v2, v3, :cond_2

    .line 44
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    aput-object v0, v3, v6

    goto :goto_0

    .line 42
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iget-object v4, p0, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->cache:[Lcom/cerience/reader/pdf/CharCodeToUnicode;

    add-int/lit8 v5, v2, -0x1

    aget-object v4, v4, v5

    aput-object v4, v3, v2

    .line 41
    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    .line 38
    .end local v0    # "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .end local v2    # "j":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method
