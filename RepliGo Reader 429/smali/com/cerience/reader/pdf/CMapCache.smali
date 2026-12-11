.class Lcom/cerience/reader/pdf/CMapCache;
.super Ljava/lang/Object;
.source "CMapCache.java"


# static fields
.field private static final size:I = 0x4


# instance fields
.field cache:[Lcom/cerience/reader/pdf/CMap;


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/cerience/reader/pdf/CMap;

    iput-object v0, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    .line 26
    iget-object v0, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 27
    return-void
.end method


# virtual methods
.method getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;
    .locals 8
    .param p1, "collection"    # Ljava/lang/String;
    .param p2, "cMapName"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 33
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aget-object v3, v3, v6

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aget-object v3, v3, v6

    invoke-virtual {v3, p1, p2}, Lcom/cerience/reader/pdf/CMap;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 34
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aget-object v0, v3, v6

    .line 53
    :goto_0
    return-object v0

    .line 36
    :cond_0
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_1
    const/4 v3, 0x4

    if-lt v1, v3, :cond_1

    .line 46
    invoke-static {p0, p1, p2}, Lcom/cerience/reader/pdf/CMap;->parse(Lcom/cerience/reader/pdf/CMapCache;Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;

    move-result-object v0

    .local v0, "cmap":Lcom/cerience/reader/pdf/CMap;
    if-eqz v0, :cond_5

    .line 47
    const/4 v2, 0x3

    .local v2, "j":I
    :goto_2
    if-ge v2, v7, :cond_4

    .line 50
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aput-object v0, v3, v6

    goto :goto_0

    .line 37
    .end local v0    # "cmap":Lcom/cerience/reader/pdf/CMap;
    .end local v2    # "j":I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aget-object v3, v3, v1

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1, p2}, Lcom/cerience/reader/pdf/CMap;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 38
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aget-object v0, v3, v1

    .line 39
    .restart local v0    # "cmap":Lcom/cerience/reader/pdf/CMap;
    move v2, v1

    .restart local v2    # "j":I
    :goto_3
    if-ge v2, v7, :cond_2

    .line 42
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    aput-object v0, v3, v6

    goto :goto_0

    .line 40
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    iget-object v4, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    add-int/lit8 v5, v2, -0x1

    aget-object v4, v4, v5

    aput-object v4, v3, v2

    .line 39
    add-int/lit8 v2, v2, -0x1

    goto :goto_3

    .line 36
    .end local v0    # "cmap":Lcom/cerience/reader/pdf/CMap;
    .end local v2    # "j":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 48
    .restart local v0    # "cmap":Lcom/cerience/reader/pdf/CMap;
    .restart local v2    # "j":I
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    iget-object v4, p0, Lcom/cerience/reader/pdf/CMapCache;->cache:[Lcom/cerience/reader/pdf/CMap;

    add-int/lit8 v5, v2, -0x1

    aget-object v4, v4, v5

    aput-object v4, v3, v2

    .line 47
    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    .line 53
    .end local v2    # "j":I
    :cond_5
    const/4 v0, 0x0

    goto :goto_0
.end method
