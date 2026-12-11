.class public abstract Lcom/cerience/reader/fofi/FoFiFontArray;
.super Ljava/lang/Object;
.source "FoFiFontArray.java"


# instance fields
.field fontString:Ljava/lang/String;

.field uncompressedSize:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "stringA"    # Ljava/lang/String;
    .param p2, "uncompressedSizeA"    # I

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/cerience/reader/fofi/FoFiFontArray;->fontString:Ljava/lang/String;

    .line 25
    iput p2, p0, Lcom/cerience/reader/fofi/FoFiFontArray;->uncompressedSize:I

    .line 26
    return-void
.end method


# virtual methods
.method public getFont()[B
    .locals 12

    .prologue
    .line 29
    iget-object v10, p0, Lcom/cerience/reader/fofi/FoFiFontArray;->fontString:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    .line 30
    .local v2, "c":[C
    array-length v9, v2

    .line 32
    .local v9, "length":I
    mul-int/lit8 v10, v9, 0x2

    new-array v0, v10, [B

    .line 33
    .local v0, "b1":[B
    const/4 v7, 0x0

    .line 34
    .local v7, "k":I
    const/4 v5, 0x0

    .local v5, "i":I
    move v8, v7

    .end local v7    # "k":I
    .local v8, "k":I
    :goto_0
    if-lt v5, v9, :cond_0

    .line 40
    new-instance v6, Ljava/util/zip/Inflater;

    invoke-direct {v6}, Ljava/util/zip/Inflater;-><init>()V

    .line 41
    .local v6, "inflater":Ljava/util/zip/Inflater;
    const/4 v10, 0x0

    array-length v11, v0

    invoke-virtual {v6, v0, v10, v11}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 42
    iget v10, p0, Lcom/cerience/reader/fofi/FoFiFontArray;->uncompressedSize:I

    new-array v1, v10, [B

    .line 44
    .local v1, "b2":[B
    :try_start_0
    invoke-virtual {v6, v1}, Ljava/util/zip/Inflater;->inflate([B)I
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    :goto_1
    invoke-virtual {v6}, Ljava/util/zip/Inflater;->end()V

    .line 49
    return-object v1

    .line 35
    .end local v1    # "b2":[B
    .end local v6    # "inflater":Ljava/util/zip/Inflater;
    :cond_0
    aget-char v3, v2, v5

    .line 36
    .local v3, "c1":C
    add-int/lit8 v7, v8, 0x1

    .end local v8    # "k":I
    .restart local v7    # "k":I
    ushr-int/lit8 v10, v3, 0x8

    int-to-byte v10, v10

    aput-byte v10, v0, v8

    .line 37
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "k":I
    .restart local v8    # "k":I
    and-int/lit16 v10, v3, 0xff

    int-to-byte v10, v10

    aput-byte v10, v0, v7

    .line 34
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 45
    .end local v3    # "c1":C
    .restart local v1    # "b2":[B
    .restart local v6    # "inflater":Ljava/util/zip/Inflater;
    :catch_0
    move-exception v4

    .line 46
    .local v4, "e":Ljava/util/zip/DataFormatException;
    const/4 v1, 0x0

    goto :goto_1
.end method
