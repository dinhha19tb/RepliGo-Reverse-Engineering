.class final Lcom/google/common/base/MediumCharMatcher;
.super Lcom/google/common/base/CharMatcher;
.source "MediumCharMatcher.java"


# annotations
.annotation build Lcom/google/common/annotations/GwtCompatible;
.end annotation


# static fields
.field private static final DESIRED_LOAD_FACTOR:D = 0.5

.field static final MAX_SIZE:I = 0x3ff


# instance fields
.field private final containsZero:Z

.field private final filter:J

.field private final table:[C


# direct methods
.method private constructor <init>([CJZLjava/lang/String;)V
    .locals 0
    .param p1, "table"    # [C
    .param p2, "filter"    # J
    .param p4, "containsZero"    # Z
    .param p5, "description"    # Ljava/lang/String;

    .prologue
    .line 37
    invoke-direct {p0, p5}, Lcom/google/common/base/CharMatcher;-><init>(Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/google/common/base/MediumCharMatcher;->table:[C

    .line 39
    iput-wide p2, p0, Lcom/google/common/base/MediumCharMatcher;->filter:J

    .line 40
    iput-boolean p4, p0, Lcom/google/common/base/MediumCharMatcher;->containsZero:Z

    .line 41
    return-void
.end method

.method private checkFilter(I)Z
    .locals 4
    .param p1, "c"    # I

    .prologue
    const-wide/16 v2, 0x1

    .line 44
    iget-wide v0, p0, Lcom/google/common/base/MediumCharMatcher;->filter:J

    shr-long/2addr v0, p1

    and-long/2addr v0, v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static chooseTableSize(I)I
    .locals 5
    .param p0, "setSize"    # I
    .annotation build Lcom/google/common/annotations/VisibleForTesting;
    .end annotation

    .prologue
    .line 60
    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    .line 61
    const/4 v0, 0x2

    .line 69
    :cond_0
    return v0

    .line 65
    :cond_1
    add-int/lit8 v1, p0, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v1

    shl-int/lit8 v0, v1, 0x1

    .line 66
    .local v0, "tableSize":I
    :goto_0
    int-to-double v1, v0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    int-to-double v3, p0

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    .line 67
    shl-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static from([CLjava/lang/String;)Lcom/google/common/base/CharMatcher;
    .locals 15
    .param p0, "chars"    # [C
    .param p1, "description"    # Ljava/lang/String;

    .prologue
    .line 83
    const-wide/16 v2, 0x0

    .line 84
    .local v2, "filter":J
    array-length v12, p0

    .line 85
    .local v12, "size":I
    const/4 v0, 0x0

    aget-char v0, p0, v0

    if-nez v0, :cond_0

    const/4 v4, 0x1

    .line 87
    .local v4, "containsZero":Z
    :goto_0
    move-object v6, p0

    .local v6, "arr$":[C
    array-length v10, v6

    .local v10, "len$":I
    const/4 v8, 0x0

    .local v8, "i$":I
    :goto_1
    if-ge v8, v10, :cond_1

    aget-char v7, v6, v8

    .line 88
    .local v7, "c":C
    const-wide/16 v13, 0x1

    shl-long/2addr v13, v7

    or-long/2addr v2, v13

    .line 87
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 85
    .end local v4    # "containsZero":Z
    .end local v6    # "arr$":[C
    .end local v7    # "c":C
    .end local v8    # "i$":I
    .end local v10    # "len$":I
    :cond_0
    const/4 v4, 0x0

    goto :goto_0

    .line 91
    .restart local v4    # "containsZero":Z
    .restart local v6    # "arr$":[C
    .restart local v8    # "i$":I
    .restart local v10    # "len$":I
    :cond_1
    invoke-static {v12}, Lcom/google/common/base/MediumCharMatcher;->chooseTableSize(I)I

    move-result v0

    new-array v1, v0, [C

    .line 92
    .local v1, "table":[C
    array-length v0, v1

    add-int/lit8 v11, v0, -0x1

    .line 93
    .local v11, "mask":I
    move-object v6, p0

    array-length v10, v6

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v10, :cond_3

    aget-char v7, v6, v8

    .line 94
    .restart local v7    # "c":C
    and-int v9, v7, v11

    .line 97
    .local v9, "index":I
    :goto_3
    aget-char v0, v1, v9

    if-nez v0, :cond_2

    .line 98
    aput-char v7, v1, v9

    .line 93
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 102
    :cond_2
    add-int/lit8 v0, v9, 0x1

    and-int v9, v0, v11

    goto :goto_3

    .line 105
    .end local v7    # "c":C
    .end local v9    # "index":I
    :cond_3
    new-instance v0, Lcom/google/common/base/MediumCharMatcher;

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/common/base/MediumCharMatcher;-><init>([CJZLjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public matches(C)Z
    .locals 5
    .param p1, "c"    # C

    .prologue
    const/4 v3, 0x0

    .line 111
    if-nez p1, :cond_1

    .line 112
    iget-boolean v3, p0, Lcom/google/common/base/MediumCharMatcher;->containsZero:Z

    .line 133
    :cond_0
    :goto_0
    return v3

    .line 114
    :cond_1
    invoke-direct {p0, p1}, Lcom/google/common/base/MediumCharMatcher;->checkFilter(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 117
    iget-object v4, p0, Lcom/google/common/base/MediumCharMatcher;->table:[C

    array-length v4, v4

    add-int/lit8 v1, v4, -0x1

    .line 118
    .local v1, "mask":I
    and-int v2, p1, v1

    .line 119
    .local v2, "startingIndex":I
    move v0, v2

    .line 122
    .local v0, "index":I
    :cond_2
    iget-object v4, p0, Lcom/google/common/base/MediumCharMatcher;->table:[C

    aget-char v4, v4, v0

    if-eqz v4, :cond_0

    .line 125
    iget-object v4, p0, Lcom/google/common/base/MediumCharMatcher;->table:[C

    aget-char v4, v4, v0

    if-ne v4, p1, :cond_3

    .line 126
    const/4 v3, 0x1

    goto :goto_0

    .line 129
    :cond_3
    add-int/lit8 v4, v0, 0x1

    and-int v0, v4, v1

    .line 132
    if-ne v0, v2, :cond_2

    goto :goto_0
.end method

.method public precomputed()Lcom/google/common/base/CharMatcher;
    .locals 0

    .prologue
    .line 78
    return-object p0
.end method
