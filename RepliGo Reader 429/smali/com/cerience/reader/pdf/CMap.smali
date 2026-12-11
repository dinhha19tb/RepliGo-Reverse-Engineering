.class Lcom/cerience/reader/pdf/CMap;
.super Ljava/lang/Object;
.source "CMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/CMap$CIDMapping;
    }
.end annotation


# static fields
.field static final CMAP_INC_RUN:I = 0x2a

.field static final CMAP_INC_RUN_END:I = 0x54

.field static final CMAP_LITERAL_RUN:I = 0x55

.field static final CMAP_LITERAL_RUN_END:I = 0x7f

.field static final CMAP_VECTOR:I = 0x0

.field static final CMAP_ZERO_RUN:I = 0x1

.field static final CMAP_ZERO_RUN_END:I = 0x29

.field private static final TOKENMAXSIZE:I = 0x400

.field private static final specialChars:[I


# instance fields
.field private buf:[B

.field private bufIndex:I

.field private bufMaxIndex:I

.field private cMapName:Ljava/lang/String;

.field private collection:Ljava/lang/String;

.field vector:Ljava/lang/Object;

.field private wMode:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x2

    .line 40
    const/16 v0, 0x100

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 41
    aput v3, v0, v1

    const/16 v1, 0x9

    aput v3, v0, v1

    const/16 v1, 0xa

    aput v3, v0, v1

    const/16 v1, 0xc

    aput v3, v0, v1

    const/16 v1, 0xd

    aput v3, v0, v1

    const/16 v1, 0x20

    .line 43
    aput v3, v0, v1

    const/16 v1, 0x25

    aput v2, v0, v1

    const/16 v1, 0x28

    aput v2, v0, v1

    const/16 v1, 0x29

    aput v2, v0, v1

    const/16 v1, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x3c

    .line 44
    aput v2, v0, v1

    const/16 v1, 0x3e

    aput v2, v0, v1

    const/16 v1, 0x5b

    .line 46
    aput v2, v0, v1

    const/16 v1, 0x5d

    aput v2, v0, v1

    const/16 v1, 0x7b

    .line 48
    aput v2, v0, v1

    const/16 v1, 0x7d

    aput v2, v0, v1

    .line 40
    sput-object v0, Lcom/cerience/reader/pdf/CMap;->specialChars:[I

    .line 57
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "collectionA"    # Ljava/lang/String;
    .param p2, "cMapNameA"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    iput-object p1, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    .line 218
    iput-object p2, p0, Lcom/cerience/reader/pdf/CMap;->cMapName:Ljava/lang/String;

    .line 219
    iput v2, p0, Lcom/cerience/reader/pdf/CMap;->wMode:I

    .line 220
    const/16 v1, 0x100

    new-array v0, v1, [Ljava/lang/Object;

    .local v0, "vec":[Ljava/lang/Object;
    iput-object v0, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    .line 221
    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 222
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1
    .param p1, "collectionA"    # Ljava/lang/String;
    .param p2, "cMapNameA"    # Ljava/lang/String;
    .param p3, "wModeA"    # I

    .prologue
    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    iput-object p1, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    .line 256
    iput-object p2, p0, Lcom/cerience/reader/pdf/CMap;->cMapName:Ljava/lang/String;

    .line 257
    iput p3, p0, Lcom/cerience/reader/pdf/CMap;->wMode:I

    .line 258
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    .line 259
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;[[C)V
    .locals 5
    .param p1, "collectionA"    # Ljava/lang/String;
    .param p2, "cMapNameA"    # Ljava/lang/String;
    .param p3, "cmapArray"    # [[C

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 228
    iput-object p1, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    .line 229
    iput-object p2, p0, Lcom/cerience/reader/pdf/CMap;->cMapName:Ljava/lang/String;

    .line 230
    iput v3, p0, Lcom/cerience/reader/pdf/CMap;->wMode:I

    .line 231
    const/16 v2, 0x100

    new-array v1, v2, [Ljava/lang/Object;

    .local v1, "vec":[Ljava/lang/Object;
    iput-object v1, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    .line 232
    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 233
    const-string v2, "-V"

    invoke-virtual {p2, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 234
    iput v4, p0, Lcom/cerience/reader/pdf/CMap;->wMode:I

    .line 236
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p3

    if-lt v0, v2, :cond_1

    .line 239
    return-void

    .line 237
    :cond_1
    aget-object v2, p3, v0

    invoke-direct {p0, v2, v4, v1}, Lcom/cerience/reader/pdf/CMap;->parseCmapToCidTable([CI[Ljava/lang/Object;)I

    .line 236
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private addCIDs(IIII)V
    .locals 5
    .param p1, "start"    # I
    .param p2, "end"    # I
    .param p3, "nBytes"    # I
    .param p4, "firstCID"    # I

    .prologue
    .line 390
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    check-cast v3, [Ljava/lang/Object;

    .line 391
    .local v3, "vec":[Ljava/lang/Object;
    add-int/lit8 v2, p3, -0x1

    .local v2, "i":I
    :goto_0
    const/4 v4, 0x1

    if-ge v2, v4, :cond_1

    .line 400
    move v1, p4

    .line 401
    .local v1, "cid":I
    and-int/lit16 v0, p1, 0xff

    .local v0, "b":I
    :goto_1
    and-int/lit16 v4, p2, 0xff

    if-le v0, v4, :cond_2

    .line 410
    .end local v1    # "cid":I
    :cond_0
    return-void

    .line 392
    .end local v0    # "b":I
    :cond_1
    mul-int/lit8 v4, v2, 0x8

    shr-int v4, p1, v4

    and-int/lit16 v0, v4, 0xff

    .line 393
    .restart local v0    # "b":I
    aget-object v4, v3, v0

    instance-of v4, v4, [Ljava/lang/Object;

    if-eqz v4, :cond_0

    .line 398
    aget-object v3, v3, v0

    .end local v3    # "vec":[Ljava/lang/Object;
    check-cast v3, [Ljava/lang/Object;

    .line 391
    .restart local v3    # "vec":[Ljava/lang/Object;
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 402
    .restart local v1    # "cid":I
    :cond_2
    aget-object v4, v3, v0

    instance-of v4, v4, [Ljava/lang/Object;

    if-nez v4, :cond_3

    .line 406
    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v1}, Ljava/lang/Integer;-><init>(I)V

    aput-object v4, v3, v0

    .line 408
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 401
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private addCodeSpace(Ljava/lang/Object;III)V
    .locals 8
    .param p1, "vec"    # Ljava/lang/Object;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "nBytes"    # I

    .prologue
    const/4 v7, 0x1

    .line 371
    if-le p4, v7, :cond_0

    .line 372
    add-int/lit8 v6, p4, -0x1

    mul-int/lit8 v6, v6, 0x8

    shr-int v6, p2, v6

    and-int/lit16 v4, v6, 0xff

    .line 373
    .local v4, "startByte":I
    add-int/lit8 v6, p4, -0x1

    mul-int/lit8 v6, v6, 0x8

    shr-int v6, p3, v6

    and-int/lit16 v1, v6, 0xff

    .line 374
    .local v1, "endByte":I
    add-int/lit8 v6, p4, -0x1

    mul-int/lit8 v6, v6, 0x8

    shl-int v6, v7, v6

    add-int/lit8 v6, v6, -0x1

    and-int v3, p2, v6

    .line 375
    .local v3, "start2":I
    add-int/lit8 v6, p4, -0x1

    mul-int/lit8 v6, v6, 0x8

    shl-int v6, v7, v6

    add-int/lit8 v6, v6, -0x1

    and-int v0, p3, v6

    .line 376
    .local v0, "end2":I
    move v2, v4

    .local v2, "i":I
    :goto_0
    if-le v2, v1, :cond_1

    .line 384
    .end local v0    # "end2":I
    .end local v1    # "endByte":I
    .end local v2    # "i":I
    .end local v3    # "start2":I
    .end local v4    # "startByte":I
    :cond_0
    return-void

    .restart local v0    # "end2":I
    .restart local v1    # "endByte":I
    .restart local v2    # "i":I
    .restart local v3    # "start2":I
    .restart local v4    # "startByte":I
    :cond_1
    move-object v6, p1

    .line 377
    check-cast v6, [Ljava/lang/Object;

    aget-object v6, v6, v2

    instance-of v6, v6, [Ljava/lang/Object;

    if-nez v6, :cond_2

    move-object v6, p1

    .line 378
    check-cast v6, [Ljava/lang/Object;

    const/16 v7, 0x100

    new-array v5, v7, [Ljava/lang/Object;

    .local v5, "vec2":[Ljava/lang/Object;
    aput-object v5, v6, v2

    .line 379
    new-instance v6, Ljava/lang/Integer;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .end local v5    # "vec2":[Ljava/lang/Object;
    :cond_2
    move-object v6, p1

    .line 381
    check-cast v6, [Ljava/lang/Object;

    aget-object v6, v6, v2

    add-int/lit8 v7, p4, -0x1

    invoke-direct {p0, v6, v3, v0, v7}, Lcom/cerience/reader/pdf/CMap;->addCodeSpace(Ljava/lang/Object;III)V

    .line 376
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static areEqual([CILjava/lang/String;)Z
    .locals 4
    .param p0, "cStr"    # [C
    .param p1, "cStrLen"    # I
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 483
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v3, p1, :cond_1

    .line 492
    :cond_0
    :goto_0
    return v2

    .line 486
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, p1, :cond_2

    .line 492
    const/4 v2, 0x1

    goto :goto_0

    .line 487
    :cond_2
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 488
    .local v0, "c":C
    aget-char v3, p0, v1

    if-ne v0, v3, :cond_0

    .line 486
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private copyVector(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5
    .param p1, "dest"    # Ljava/lang/Object;
    .param p2, "src"    # Ljava/lang/Object;

    .prologue
    const/16 v4, 0x100

    .line 349
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v4, :cond_0

    .line 364
    return-void

    :cond_0
    move-object v2, p2

    .line 350
    check-cast v2, [Ljava/lang/Object;

    aget-object v2, v2, v0

    instance-of v2, v2, [Ljava/lang/Object;

    if-eqz v2, :cond_3

    move-object v2, p1

    .line 351
    check-cast v2, [Ljava/lang/Object;

    aget-object v2, v2, v0

    instance-of v2, v2, [Ljava/lang/Object;

    if-nez v2, :cond_1

    move-object v2, p1

    .line 352
    check-cast v2, [Ljava/lang/Object;

    new-array v1, v4, [Ljava/lang/Object;

    .local v1, "vec":[Ljava/lang/Object;
    aput-object v1, v2, v0

    .line 353
    new-instance v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .end local v1    # "vec":[Ljava/lang/Object;
    :cond_1
    move-object v2, p1

    .line 355
    check-cast v2, [Ljava/lang/Object;

    aget-object v3, v2, v0

    move-object v2, p2

    check-cast v2, [Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-direct {p0, v3, v2}, Lcom/cerience/reader/pdf/CMap;->copyVector(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 349
    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move-object v2, p1

    .line 357
    check-cast v2, [Ljava/lang/Object;

    aget-object v2, v2, v0

    instance-of v2, v2, [Ljava/lang/Object;

    if-nez v2, :cond_2

    move-object v2, p1

    .line 360
    check-cast v2, [Ljava/lang/Object;

    move-object v3, p2

    check-cast v3, [Ljava/lang/Object;

    aget-object v3, v3, v0

    aput-object v3, v2, v0

    goto :goto_1
.end method

.method static parse(Lcom/cerience/reader/pdf/CMapCache;Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;
    .locals 4
    .param p0, "cache"    # Lcom/cerience/reader/pdf/CMapCache;
    .param p1, "collectionA"    # Ljava/lang/String;
    .param p2, "cMapNameA"    # Ljava/lang/String;

    .prologue
    .line 92
    const/4 v0, 0x0

    .line 95
    .local v0, "cmap":Lcom/cerience/reader/pdf/CMap;
    const-string v2, "Identity"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "Identity-H"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 96
    :cond_0
    new-instance v2, Lcom/cerience/reader/pdf/CMap;

    const/4 v3, 0x0

    invoke-direct {v2, p1, p2, v3}, Lcom/cerience/reader/pdf/CMap;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 116
    :goto_0
    return-object v2

    .line 98
    :cond_1
    const-string v2, "Identity-V"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 99
    new-instance v2, Lcom/cerience/reader/pdf/CMap;

    const/4 v3, 0x1

    invoke-direct {v2, p1, p2, v3}, Lcom/cerience/reader/pdf/CMap;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 103
    :cond_2
    const/4 v1, 0x0

    .line 104
    .local v1, "cmapArray":[[C
    const-string v2, "Adobe-GB1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 105
    invoke-static {p2}, Lcom/cerience/reader/pdf/CmapToCidTableG1;->getCmapToCidTable(Ljava/lang/String;)[[C

    move-result-object v1

    .line 113
    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    .line 114
    new-instance v0, Lcom/cerience/reader/pdf/CMap;

    .end local v0    # "cmap":Lcom/cerience/reader/pdf/CMap;
    invoke-direct {v0, p1, p2, v1}, Lcom/cerience/reader/pdf/CMap;-><init>(Ljava/lang/String;Ljava/lang/String;[[C)V

    .restart local v0    # "cmap":Lcom/cerience/reader/pdf/CMap;
    :cond_4
    move-object v2, v0

    .line 116
    goto :goto_0

    .line 106
    :cond_5
    const-string v2, "Adobe-CNS1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 107
    invoke-static {p2}, Lcom/cerience/reader/pdf/CmapToCidTableC1;->getCmapToCidTable(Ljava/lang/String;)[[C

    move-result-object v1

    .line 108
    goto :goto_1

    :cond_6
    const-string v2, "Adobe-Japan1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 109
    invoke-static {p2}, Lcom/cerience/reader/pdf/CmapToCidTableJ1;->getCmapToCidTable(Ljava/lang/String;)[[C

    move-result-object v1

    .line 110
    goto :goto_1

    :cond_7
    const-string v2, "Adobe-Korea1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 111
    invoke-static {p2}, Lcom/cerience/reader/pdf/CmapToCidTableK1;->getCmapToCidTable(Ljava/lang/String;)[[C

    move-result-object v1

    goto :goto_1
.end method

.method static parse(Ljava/lang/String;[B)Lcom/cerience/reader/pdf/CMap;
    .locals 2
    .param p0, "collectionA"    # Ljava/lang/String;
    .param p1, "buf"    # [B

    .prologue
    .line 121
    const/4 v0, 0x0

    .line 123
    .local v0, "cMap":Lcom/cerience/reader/pdf/CMap;
    new-instance v0, Lcom/cerience/reader/pdf/CMap;

    .end local v0    # "cMap":Lcom/cerience/reader/pdf/CMap;
    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/pdf/CMap;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    .restart local v0    # "cMap":Lcom/cerience/reader/pdf/CMap;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CMap;->parse2([B)V

    .line 125
    return-object v0
.end method

.method private parseCmapToCidTable([CI[Ljava/lang/Object;)I
    .locals 13
    .param p1, "cmapArray"    # [C
    .param p2, "arrayOffset"    # I
    .param p3, "vector"    # [Ljava/lang/Object;

    .prologue
    .line 265
    move v6, p2

    .line 266
    .local v6, "offset":I
    const/4 v1, 0x0

    .line 267
    .local v1, "index":I
    new-instance v10, Ljava/lang/Integer;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Ljava/lang/Integer;-><init>(I)V

    .local v10, "zero":Ljava/lang/Integer;
    move v2, v1

    .end local v1    # "index":I
    .local v2, "index":I
    move v7, v6

    .line 268
    .end local v6    # "offset":I
    .local v7, "offset":I
    :cond_0
    :goto_0
    const/16 v11, 0x100

    if-lt v2, v11, :cond_1

    .line 312
    return v7

    .line 269
    :cond_1
    add-int/lit8 v6, v7, 0x1

    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    aget-char v0, p1, v7

    .line 270
    .local v0, "c":C
    if-nez v0, :cond_3

    .line 271
    const/4 v5, 0x0

    .line 272
    .local v5, "newVector":[Ljava/lang/Object;
    aget-object v11, p3, v2

    instance-of v11, v11, [Ljava/lang/Object;

    if-eqz v11, :cond_2

    .line 273
    aget-object v5, p3, v2

    .end local v5    # "newVector":[Ljava/lang/Object;
    check-cast v5, [Ljava/lang/Object;

    .line 277
    .restart local v5    # "newVector":[Ljava/lang/Object;
    :goto_1
    invoke-direct {p0, p1, v6, v5}, Lcom/cerience/reader/pdf/CMap;->parseCmapToCidTable([CI[Ljava/lang/Object;)I

    move-result v6

    .line 278
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "index":I
    .restart local v1    # "index":I
    aput-object v5, p3, v2

    move v2, v1

    .end local v1    # "index":I
    .restart local v2    # "index":I
    move v7, v6

    .line 279
    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    goto :goto_0

    .line 275
    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    :cond_2
    const/16 v11, 0x100

    new-array v5, v11, [Ljava/lang/Object;

    goto :goto_1

    .line 279
    .end local v5    # "newVector":[Ljava/lang/Object;
    :cond_3
    const/4 v11, 0x1

    if-lt v0, v11, :cond_7

    const/16 v11, 0x29

    if-gt v0, v11, :cond_7

    .line 280
    const/4 v11, 0x1

    if-ne v0, v11, :cond_4

    .line 281
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    aget-char v4, p1, v6

    .local v4, "len":I
    move v6, v7

    .line 285
    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    :goto_2
    const/4 v3, 0x0

    .local v3, "j":I
    move v1, v2

    .end local v2    # "index":I
    .restart local v1    # "index":I
    :goto_3
    if-lt v3, v4, :cond_5

    move v2, v1

    .end local v1    # "index":I
    .restart local v2    # "index":I
    move v7, v6

    .line 291
    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    goto :goto_0

    .line 283
    .end local v3    # "j":I
    .end local v4    # "len":I
    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    :cond_4
    add-int/lit8 v4, v0, -0x1

    .restart local v4    # "len":I
    goto :goto_2

    .line 286
    .end local v2    # "index":I
    .restart local v1    # "index":I
    .restart local v3    # "j":I
    :cond_5
    aget-object v11, p3, v1

    if-nez v11, :cond_6

    .line 287
    aput-object v10, p3, v1

    .line 289
    :cond_6
    add-int/lit8 v1, v1, 0x1

    .line 285
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 291
    .end local v1    # "index":I
    .end local v3    # "j":I
    .end local v4    # "len":I
    .restart local v2    # "index":I
    :cond_7
    const/16 v11, 0x2a

    if-lt v0, v11, :cond_9

    const/16 v11, 0x54

    if-gt v0, v11, :cond_9

    .line 292
    const/16 v11, 0x2a

    if-ne v0, v11, :cond_8

    .line 293
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    aget-char v4, p1, v6

    .restart local v4    # "len":I
    move v6, v7

    .line 297
    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    :goto_4
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    aget-char v8, p1, v6

    .line 298
    .local v8, "val":I
    const/4 v3, 0x0

    .restart local v3    # "j":I
    move v9, v8

    .end local v8    # "val":I
    .local v9, "val":I
    :goto_5
    if-ge v3, v4, :cond_0

    .line 299
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "index":I
    .restart local v1    # "index":I
    new-instance v11, Ljava/lang/Integer;

    add-int/lit8 v8, v9, 0x1

    .end local v9    # "val":I
    .restart local v8    # "val":I
    invoke-direct {v11, v9}, Ljava/lang/Integer;-><init>(I)V

    aput-object v11, p3, v2

    .line 298
    add-int/lit8 v3, v3, 0x1

    move v9, v8

    .end local v8    # "val":I
    .restart local v9    # "val":I
    move v2, v1

    .end local v1    # "index":I
    .restart local v2    # "index":I
    goto :goto_5

    .line 295
    .end local v3    # "j":I
    .end local v4    # "len":I
    .end local v7    # "offset":I
    .end local v9    # "val":I
    .restart local v6    # "offset":I
    :cond_8
    add-int/lit8 v4, v0, -0x2a

    .restart local v4    # "len":I
    goto :goto_4

    .line 301
    .end local v4    # "len":I
    :cond_9
    const/16 v11, 0x55

    if-lt v0, v11, :cond_b

    const/16 v11, 0x7f

    if-gt v0, v11, :cond_b

    .line 302
    const/16 v11, 0x55

    if-ne v0, v11, :cond_a

    .line 303
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    aget-char v4, p1, v6

    .restart local v4    # "len":I
    move v6, v7

    .line 307
    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    :goto_6
    const/4 v3, 0x0

    .restart local v3    # "j":I
    move v7, v6

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    :goto_7
    if-ge v3, v4, :cond_0

    .line 308
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "index":I
    .restart local v1    # "index":I
    new-instance v11, Ljava/lang/Integer;

    add-int/lit8 v6, v7, 0x1

    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    aget-char v12, p1, v7

    invoke-direct {v11, v12}, Ljava/lang/Integer;-><init>(I)V

    aput-object v11, p3, v2

    .line 307
    add-int/lit8 v3, v3, 0x1

    move v2, v1

    .end local v1    # "index":I
    .restart local v2    # "index":I
    move v7, v6

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    goto :goto_7

    .line 305
    .end local v3    # "j":I
    .end local v4    # "len":I
    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    :cond_a
    add-int/lit8 v4, v0, -0x55

    .restart local v4    # "len":I
    goto :goto_6

    .end local v4    # "len":I
    :cond_b
    move v7, v6

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    goto/16 :goto_0
.end method

.method static parseInt([CII)I
    .locals 4
    .param p0, "cStr"    # [C
    .param p1, "start"    # I
    .param p2, "end"    # I

    .prologue
    .line 449
    const/4 v2, 0x0

    .line 450
    .local v2, "val":I
    move v1, p1

    .local v1, "i":I
    :goto_0
    if-lt v1, p2, :cond_0

    .line 460
    :goto_1
    return v2

    .line 451
    :cond_0
    aget-char v0, p0, v1

    .line 452
    .local v0, "c":C
    mul-int/lit8 v2, v2, 0xa

    .line 453
    const/16 v3, 0x30

    if-lt v0, v3, :cond_1

    const/16 v3, 0x39

    if-gt v0, v3, :cond_1

    .line 454
    add-int/lit8 v3, v0, -0x30

    add-int/2addr v2, v3

    .line 450
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 456
    :cond_1
    const/4 v2, 0x0

    .line 457
    goto :goto_1
.end method

.method static parseInt16([CII)I
    .locals 4
    .param p0, "cStr"    # [C
    .param p1, "start"    # I
    .param p2, "end"    # I

    .prologue
    .line 464
    const/4 v2, 0x0

    .line 465
    .local v2, "val":I
    move v1, p1

    .local v1, "i":I
    :goto_0
    if-lt v1, p2, :cond_0

    .line 479
    :goto_1
    return v2

    .line 466
    :cond_0
    aget-char v0, p0, v1

    .line 467
    .local v0, "c":C
    mul-int/lit8 v2, v2, 0x10

    .line 468
    const/16 v3, 0x30

    if-lt v0, v3, :cond_1

    const/16 v3, 0x39

    if-gt v0, v3, :cond_1

    .line 469
    add-int/lit8 v3, v0, -0x30

    add-int/2addr v2, v3

    .line 465
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 470
    :cond_1
    const/16 v3, 0x41

    if-lt v0, v3, :cond_2

    const/16 v3, 0x46

    if-gt v0, v3, :cond_2

    .line 471
    add-int/lit8 v3, v0, -0x41

    add-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    .line 472
    goto :goto_2

    :cond_2
    const/16 v3, 0x61

    if-lt v0, v3, :cond_3

    const/16 v3, 0x66

    if-gt v0, v3, :cond_3

    .line 473
    add-int/lit8 v3, v0, -0x61

    add-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    .line 474
    goto :goto_2

    .line 475
    :cond_3
    const/4 v2, 0x0

    .line 476
    goto :goto_1
.end method

.method private useCMap(Lcom/cerience/reader/pdf/CMapCache;Ljava/lang/String;)V
    .locals 3
    .param p1, "cache"    # Lcom/cerience/reader/pdf/CMapCache;
    .param p2, "useName"    # Ljava/lang/String;

    .prologue
    .line 334
    if-eqz p1, :cond_0

    .line 335
    iget-object v1, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    invoke-virtual {p1, v1, p2}, Lcom/cerience/reader/pdf/CMapCache;->getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;

    move-result-object v0

    .line 339
    .local v0, "subCMap":Lcom/cerience/reader/pdf/CMap;
    :goto_0
    if-nez v0, :cond_1

    .line 343
    :goto_1
    return-void

    .line 337
    .end local v0    # "subCMap":Lcom/cerience/reader/pdf/CMap;
    :cond_0
    sget-object v1, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    iget-object v2, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    invoke-virtual {v1, v2, p2}, Lcom/cerience/reader/pdf/GlobalParams;->getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;

    move-result-object v0

    .restart local v0    # "subCMap":Lcom/cerience/reader/pdf/CMap;
    goto :goto_0

    .line 342
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    iget-object v2, v0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lcom/cerience/reader/pdf/CMap;->copyVector(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1
.end method


# virtual methods
.method getCID(Ljava/lang/String;I)Lcom/cerience/reader/pdf/CMap$CIDMapping;
    .locals 9
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "start"    # I

    .prologue
    const/4 v8, 0x2

    const/4 v7, 0x0

    .line 420
    iget-object v3, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    .local v3, "vec":Ljava/lang/Object;
    if-nez v3, :cond_1

    .line 422
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, p2

    if-ge v5, v8, :cond_0

    .line 423
    new-instance v5, Lcom/cerience/reader/pdf/CMap$CIDMapping;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, p2

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/pdf/CMap$CIDMapping;-><init>(II)V

    .line 435
    :goto_0
    return-object v5

    .line 425
    :cond_0
    new-instance v5, Lcom/cerience/reader/pdf/CMap$CIDMapping;

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    .line 426
    add-int/lit8 v7, p2, 0x1

    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    .line 425
    invoke-direct {v5, v8, v6}, Lcom/cerience/reader/pdf/CMap$CIDMapping;-><init>(II)V

    goto :goto_0

    .line 428
    :cond_1
    move v1, p2

    .line 430
    .local v1, "n":I
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-lt v1, v5, :cond_2

    .line 431
    new-instance v5, Lcom/cerience/reader/pdf/CMap$CIDMapping;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, p2

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/pdf/CMap$CIDMapping;-><init>(II)V

    goto :goto_0

    .line 433
    :cond_2
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "n":I
    .local v2, "n":I
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    and-int/lit16 v0, v5, 0xff

    .local v0, "i":I
    move-object v5, v3

    .line 434
    check-cast v5, [Ljava/lang/Object;

    aget-object v4, v5, v0

    .local v4, "vec2":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_3

    .line 435
    new-instance v5, Lcom/cerience/reader/pdf/CMap$CIDMapping;

    sub-int v6, v2, p2

    check-cast v4, Ljava/lang/Integer;

    .end local v4    # "vec2":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/pdf/CMap$CIDMapping;-><init>(II)V

    goto :goto_0

    .line 437
    .restart local v4    # "vec2":Ljava/lang/Object;
    :cond_3
    move-object v3, v4

    move v1, v2

    .line 429
    .end local v2    # "n":I
    .restart local v1    # "n":I
    goto :goto_1
.end method

.method getCollection()Ljava/lang/String;
    .locals 1

    .prologue
    .line 320
    iget-object v0, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    return-object v0
.end method

.method getToken([C)I
    .locals 9
    .param p1, "token"    # [C

    .prologue
    const/4 v7, 0x1

    const/16 v8, 0x400

    .line 501
    const/4 v3, 0x0

    .line 504
    .local v3, "tokenIndex":I
    const/4 v2, 0x0

    .line 506
    .local v2, "comment":Z
    :cond_0
    :goto_0
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufMaxIndex:I

    if-lt v5, v6, :cond_1

    .line 507
    const/4 v5, 0x0

    .line 568
    :goto_1
    return v5

    .line 509
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/pdf/CMap;->buf:[B

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    aget-byte v5, v5, v6

    and-int/lit16 v1, v5, 0xff

    .line 510
    .local v1, "c":I
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    .line 511
    if-eqz v2, :cond_3

    .line 512
    const/16 v5, 0xd

    if-eq v1, v5, :cond_2

    const/16 v5, 0xa

    if-ne v1, v5, :cond_0

    .line 513
    :cond_2
    const/4 v2, 0x0

    .line 515
    goto :goto_0

    :cond_3
    const/16 v5, 0x25

    if-ne v1, v5, :cond_4

    .line 516
    const/4 v2, 0x1

    .line 517
    goto :goto_0

    :cond_4
    sget-object v5, Lcom/cerience/reader/pdf/CMap;->specialChars:[I

    aget v5, v5, v1

    if-eq v5, v7, :cond_0

    .line 524
    if-ge v3, v8, :cond_5

    .line 525
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .local v4, "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .line 527
    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    :cond_5
    const/16 v5, 0x28

    if-ne v1, v5, :cond_b

    .line 528
    const/4 v0, 0x0

    .line 529
    .local v0, "backslash":Z
    :goto_2
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufMaxIndex:I

    if-lt v5, v6, :cond_7

    .end local v0    # "backslash":Z
    :cond_6
    :goto_3
    move v5, v3

    .line 568
    goto :goto_1

    .line 530
    .restart local v0    # "backslash":Z
    :cond_7
    iget-object v5, p0, Lcom/cerience/reader/pdf/CMap;->buf:[B

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    aget-byte v5, v5, v6

    and-int/lit16 v1, v5, 0xff

    .line 531
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    .line 533
    if-ge v3, v8, :cond_8

    .line 534
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .restart local v4    # "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .line 536
    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    :cond_8
    const/16 v5, 0x5c

    if-ne v1, v5, :cond_9

    .line 537
    const/4 v0, 0x1

    .line 538
    goto :goto_2

    :cond_9
    if-nez v0, :cond_a

    const/16 v5, 0x29

    if-eq v1, v5, :cond_6

    .line 541
    :cond_a
    const/4 v0, 0x0

    goto :goto_2

    .line 544
    .end local v0    # "backslash":Z
    :cond_b
    const/16 v5, 0x3c

    if-ne v1, v5, :cond_e

    .line 545
    :cond_c
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufMaxIndex:I

    if-ge v5, v6, :cond_6

    .line 546
    iget-object v5, p0, Lcom/cerience/reader/pdf/CMap;->buf:[B

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    aget-byte v5, v5, v6

    and-int/lit16 v1, v5, 0xff

    .line 547
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    .line 548
    sget-object v5, Lcom/cerience/reader/pdf/CMap;->specialChars:[I

    aget v5, v5, v1

    if-eq v5, v7, :cond_d

    .line 550
    if-ge v3, v8, :cond_d

    .line 551
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .restart local v4    # "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .line 554
    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    :cond_d
    const/16 v5, 0x3e

    if-ne v1, v5, :cond_c

    goto :goto_3

    .line 558
    :cond_e
    const/16 v5, 0x5b

    if-eq v1, v5, :cond_6

    const/16 v5, 0x5d

    if-eq v1, v5, :cond_6

    .line 559
    :cond_f
    :goto_4
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    iget v6, p0, Lcom/cerience/reader/pdf/CMap;->bufMaxIndex:I

    if-ge v5, v6, :cond_6

    sget-object v5, Lcom/cerience/reader/pdf/CMap;->specialChars:[I

    iget-object v6, p0, Lcom/cerience/reader/pdf/CMap;->buf:[B

    iget v7, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    aget-byte v6, v6, v7

    and-int/lit16 v1, v6, 0xff

    aget v5, v5, v1

    if-nez v5, :cond_6

    .line 560
    iget v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    .line 562
    if-ge v3, v8, :cond_f

    .line 563
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "tokenIndex":I
    .restart local v4    # "tokenIndex":I
    int-to-char v5, v1

    aput-char v5, p1, v3

    move v3, v4

    .end local v4    # "tokenIndex":I
    .restart local v3    # "tokenIndex":I
    goto :goto_4
.end method

.method getWMode()I
    .locals 1

    .prologue
    .line 445
    iget v0, p0, Lcom/cerience/reader/pdf/CMap;->wMode:I

    return v0
.end method

.method match(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .param p1, "collectionA"    # Ljava/lang/String;
    .param p2, "cMapNameA"    # Ljava/lang/String;

    .prologue
    .line 328
    iget-object v0, p0, Lcom/cerience/reader/pdf/CMap;->collection:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/CMap;->cMapName:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method parse2([B)V
    .locals 13
    .param p1, "bufA"    # [B

    .prologue
    .line 134
    iput-object p1, p0, Lcom/cerience/reader/pdf/CMap;->buf:[B

    .line 135
    const/4 v9, 0x0

    iput v9, p0, Lcom/cerience/reader/pdf/CMap;->bufIndex:I

    .line 136
    iget-object v9, p0, Lcom/cerience/reader/pdf/CMap;->buf:[B

    array-length v9, v9

    iput v9, p0, Lcom/cerience/reader/pdf/CMap;->bufMaxIndex:I

    .line 138
    const/16 v9, 0x400

    new-array v3, v9, [C

    .line 139
    .local v3, "tok1":[C
    const/16 v9, 0x400

    new-array v5, v9, [C

    .line 140
    .local v5, "tok2":[C
    const/16 v9, 0x400

    new-array v7, v9, [C

    .line 141
    .local v7, "tok3":[C
    const/4 v8, 0x0

    .local v8, "tok3Len":I
    move v6, v8

    .local v6, "tok2Len":I
    move v4, v8

    .line 142
    .local v4, "tok1Len":I
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    .line 143
    :goto_0
    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v6

    if-nez v6, :cond_0

    .line 212
    return-void

    .line 144
    :cond_0
    const-string v9, "usecmap"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 145
    const/4 v9, 0x0

    aget-char v9, v3, v9

    const/16 v10, 0x2f

    if-ne v9, v10, :cond_1

    .line 146
    const/4 v9, 0x0

    new-instance v10, Ljava/lang/String;

    const/4 v11, 0x1

    add-int/lit8 v12, v4, -0x1

    invoke-direct {v10, v3, v11, v12}, Ljava/lang/String;-><init>([CII)V

    invoke-direct {p0, v9, v10}, Lcom/cerience/reader/pdf/CMap;->useCMap(Lcom/cerience/reader/pdf/CMapCache;Ljava/lang/String;)V

    .line 148
    :cond_1
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    .line 149
    goto :goto_0

    :cond_2
    const-string v9, "/WMode"

    invoke-static {v3, v4, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 150
    const/4 v9, 0x0

    invoke-static {v5, v9, v6}, Lcom/cerience/reader/pdf/CMap;->parseInt16([CII)I

    move-result v9

    iput v9, p0, Lcom/cerience/reader/pdf/CMap;->wMode:I

    .line 151
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    .line 152
    goto :goto_0

    :cond_3
    const-string v9, "begincodespacerange"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 153
    :cond_4
    :goto_1
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    if-nez v4, :cond_6

    .line 167
    :cond_5
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    .line 168
    goto :goto_0

    .line 154
    :cond_6
    const-string v9, "endcodespacerange"

    invoke-static {v3, v4, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 157
    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v6

    if-eqz v6, :cond_5

    const-string v9, "endcodespacerange"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 161
    const/4 v9, 0x0

    aget-char v9, v3, v9

    const/16 v10, 0x3c

    if-ne v9, v10, :cond_4

    const/4 v9, 0x0

    aget-char v9, v5, v9

    const/16 v10, 0x3c

    if-ne v9, v10, :cond_4

    if-ne v4, v6, :cond_4

    const/4 v9, 0x4

    if-lt v4, v9, :cond_4

    and-int/lit8 v9, v4, 0x1

    if-nez v9, :cond_4

    .line 162
    const/4 v9, 0x1

    add-int/lit8 v10, v4, -0x1

    invoke-static {v3, v9, v10}, Lcom/cerience/reader/pdf/CMap;->parseInt16([CII)I

    move-result v2

    .line 163
    .local v2, "start":I
    const/4 v9, 0x1

    add-int/lit8 v10, v6, -0x1

    invoke-static {v5, v9, v10}, Lcom/cerience/reader/pdf/CMap;->parseInt16([CII)I

    move-result v1

    .line 164
    .local v1, "end":I
    iget-object v9, p0, Lcom/cerience/reader/pdf/CMap;->vector:Ljava/lang/Object;

    add-int/lit8 v10, v4, -0x2

    div-int/lit8 v10, v10, 0x2

    invoke-direct {p0, v9, v2, v1, v10}, Lcom/cerience/reader/pdf/CMap;->addCodeSpace(Ljava/lang/Object;III)V

    goto :goto_1

    .line 168
    .end local v1    # "end":I
    .end local v2    # "start":I
    :cond_7
    const-string v9, "begincidchar"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 169
    :cond_8
    :goto_2
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    if-nez v4, :cond_a

    .line 186
    :cond_9
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    .line 187
    goto/16 :goto_0

    .line 170
    :cond_a
    const-string v9, "endcidchar"

    invoke-static {v3, v4, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_9

    .line 173
    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v6

    if-eqz v6, :cond_9

    const-string v9, "endcidchar"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_9

    .line 177
    const/4 v9, 0x0

    aget-char v9, v3, v9

    const/16 v10, 0x3c

    if-eq v9, v10, :cond_b

    const/4 v9, 0x4

    if-lt v4, v9, :cond_b

    and-int/lit8 v9, v4, 0x1

    if-nez v9, :cond_b

    add-int/lit8 v9, v4, -0x1

    aget-char v9, v3, v9

    const/16 v10, 0x3e

    if-eq v9, v10, :cond_8

    .line 183
    :cond_b
    const/4 v9, 0x1

    add-int/lit8 v10, v4, -0x1

    invoke-static {v3, v9, v10}, Lcom/cerience/reader/pdf/CMap;->parseInt16([CII)I

    move-result v0

    .line 184
    .local v0, "code":I
    add-int/lit8 v9, v4, -0x2

    div-int/lit8 v9, v9, 0x2

    const/4 v10, 0x0

    invoke-static {v5, v10, v6}, Lcom/cerience/reader/pdf/CMap;->parseInt([CII)I

    move-result v10

    invoke-direct {p0, v0, v0, v9, v10}, Lcom/cerience/reader/pdf/CMap;->addCIDs(IIII)V

    goto :goto_2

    .line 187
    .end local v0    # "code":I
    :cond_c
    const-string v9, "begincidrange"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 188
    :cond_d
    :goto_3
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    if-nez v4, :cond_f

    .line 205
    :cond_e
    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v4

    .line 206
    goto/16 :goto_0

    .line 189
    :cond_f
    const-string v9, "endcidrange"

    invoke-static {v3, v4, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_e

    .line 192
    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v6

    if-eqz v6, :cond_e

    const-string v9, "endcidrange"

    invoke-static {v5, v6, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_e

    .line 193
    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/CMap;->getToken([C)I

    move-result v8

    if-eqz v8, :cond_e

    const-string v9, "endcidrange"

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/pdf/CMap;->areEqual([CILjava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_e

    .line 197
    const/4 v9, 0x0

    aget-char v9, v3, v9

    const/16 v10, 0x3c

    if-ne v9, v10, :cond_d

    const/4 v9, 0x0

    aget-char v9, v5, v9

    const/16 v10, 0x3c

    if-ne v9, v10, :cond_d

    if-ne v4, v6, :cond_d

    const/4 v9, 0x4

    if-lt v4, v9, :cond_d

    and-int/lit8 v9, v4, 0x1

    if-nez v9, :cond_d

    .line 200
    const/4 v9, 0x1

    add-int/lit8 v10, v4, -0x1

    invoke-static {v3, v9, v10}, Lcom/cerience/reader/pdf/CMap;->parseInt16([CII)I

    move-result v2

    .line 201
    .restart local v2    # "start":I
    const/4 v9, 0x1

    add-int/lit8 v10, v6, -0x1

    invoke-static {v5, v9, v10}, Lcom/cerience/reader/pdf/CMap;->parseInt16([CII)I

    move-result v1

    .line 202
    .restart local v1    # "end":I
    add-int/lit8 v9, v4, -0x2

    div-int/lit8 v9, v9, 0x2

    const/4 v10, 0x0

    invoke-static {v7, v10, v8}, Lcom/cerience/reader/pdf/CMap;->parseInt([CII)I

    move-result v10

    invoke-direct {p0, v2, v1, v9, v10}, Lcom/cerience/reader/pdf/CMap;->addCIDs(IIII)V

    goto :goto_3

    .line 208
    .end local v1    # "end":I
    .end local v2    # "start":I
    :cond_10
    move v4, v6

    .line 209
    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v5, v9, v3, v10, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_0
.end method
