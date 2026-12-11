.class public Lcom/cerience/reader/pdf/GlobalParams;
.super Ljava/lang/Object;
.source "GlobalParams.java"


# static fields
.field private static final cidToUnicodeCacheSize:I = 0x4

.field static final eolDOS:I = 0x2

.field static final eolMac:I = 0x3

.field static final eolUnix:I = 0x1

.field public static obj:Lcom/cerience/reader/pdf/GlobalParams; = null

.field static final psLevel1:I = 0x1

.field static final psLevel1Sep:I = 0x2

.field static final psLevel2:I = 0x3

.field static final psLevel2Sep:I = 0x4

.field static final psLevel3:I = 0x5

.field static final psLevel3Sep:I = 0x6

.field private static final unicodeToUnicodeCacheSize:I = 0x4


# instance fields
.field private baseDir:Ljava/lang/String;

.field private cMapCache:Lcom/cerience/reader/pdf/CMapCache;

.field private cMapDirs:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

.field private cidToUnicodes:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private errQuiet:Z

.field private fontDirs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private macRomanReverseMap:Lcom/cerience/reader/pdf/NameToCharCode;

.field private mapNumericCharNames:Z

.field private mapUnknownCharNames:Z

.field private nameToUnicode:Lcom/cerience/reader/pdf/NameToCharCode;

.field private printCommands:Z

.field private psASCIIHex:Z

.field psCenter:Z

.field psCrop:Z

.field private psDuplex:Z

.field private psEmbedCIDPostScript:Z

.field private psEmbedCIDTrueType:Z

.field private psEmbedTrueType:Z

.field private psEmbedType1:Z

.field psExpandSmaller:Z

.field private psFile:Ljava/lang/String;

.field private psFonts:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/pdf/PSFontParam;",
            ">;"
        }
    .end annotation
.end field

.field private psFonts16:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/PSFontParam;",
            ">;"
        }
    .end annotation
.end field

.field private psImageableLLX:I

.field private psImageableLLY:I

.field private psImageableURX:I

.field private psImageableURY:I

.field private psLevel:I

.field private psNamedFonts16:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/PSFontParam;",
            ">;"
        }
    .end annotation
.end field

.field private psOPI:Z

.field private psPaperHeight:I

.field private psPaperWidth:I

.field private psPreload:Z

.field psShrinkLarger:Z

.field private residentUnicodeMaps:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/pdf/UnicodeMap;",
            ">;"
        }
    .end annotation
.end field

.field private textEOL:I

.field private textEncoding:Ljava/lang/String;

.field private textKeepTinyChars:Z

.field private textPageBreaks:Z

.field private toUnicodeDirs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private unicodeMapCache:Lcom/cerience/reader/pdf/UnicodeMapCache;

.field private unicodeMaps:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private unicodeToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

.field private unicodeToUnicodes:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x0

    sput-object v0, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 9
    .param p1, "cfgFileName"    # Ljava/lang/String;

    .prologue
    const/4 v8, 0x4

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    new-instance v4, Lcom/cerience/reader/pdf/NameToCharCode;

    invoke-direct {v4}, Lcom/cerience/reader/pdf/NameToCharCode;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->macRomanReverseMap:Lcom/cerience/reader/pdf/NameToCharCode;

    .line 215
    const/16 v2, 0xff

    .local v2, "i":I
    :goto_0
    if-gez v2, :cond_1

    .line 221
    const-string v4, ""

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->baseDir:Ljava/lang/String;

    .line 222
    new-instance v4, Lcom/cerience/reader/pdf/NameToCharCode;

    invoke-direct {v4}, Lcom/cerience/reader/pdf/NameToCharCode;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->nameToUnicode:Lcom/cerience/reader/pdf/NameToCharCode;

    .line 223
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodes:Ljava/util/Hashtable;

    .line 224
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodes:Ljava/util/Hashtable;

    .line 225
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    .line 226
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeMaps:Ljava/util/Hashtable;

    .line 227
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->cMapDirs:Ljava/util/Hashtable;

    .line 228
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->toUnicodeDirs:Ljava/util/Vector;

    .line 229
    const/16 v4, 0x264

    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 230
    const/16 v4, 0x318

    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    .line 231
    iput v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I

    iput v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I

    .line 232
    iget v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I

    .line 233
    iget v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I

    .line 234
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCrop:Z

    .line 235
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psExpandSmaller:Z

    .line 236
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psShrinkLarger:Z

    .line 237
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCenter:Z

    .line 238
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psDuplex:Z

    .line 239
    const/4 v4, 0x3

    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    .line 240
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFile:Ljava/lang/String;

    .line 241
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts:Ljava/util/Hashtable;

    .line 242
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psNamedFonts16:Ljava/util/Vector;

    .line 243
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts16:Ljava/util/Vector;

    .line 244
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedType1:Z

    .line 245
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedTrueType:Z

    .line 246
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDPostScript:Z

    .line 247
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDTrueType:Z

    .line 248
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPreload:Z

    .line 249
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psOPI:Z

    .line 250
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->psASCIIHex:Z

    .line 251
    const-string v4, "Latin1"

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEncoding:Ljava/lang/String;

    .line 252
    iput v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I

    .line 253
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->textPageBreaks:Z

    .line 254
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->textKeepTinyChars:Z

    .line 255
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->fontDirs:Ljava/util/Vector;

    .line 256
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapNumericCharNames:Z

    .line 257
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapUnknownCharNames:Z

    .line 258
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GlobalParams;->printCommands:Z

    .line 260
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->errQuiet:Z

    .line 262
    new-instance v4, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-direct {v4, v8}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;-><init>(I)V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    .line 264
    new-instance v4, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-direct {v4, v8}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;-><init>(I)V

    .line 263
    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    .line 265
    new-instance v4, Lcom/cerience/reader/pdf/UnicodeMapCache;

    invoke-direct {v4}, Lcom/cerience/reader/pdf/UnicodeMapCache;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeMapCache:Lcom/cerience/reader/pdf/UnicodeMapCache;

    .line 266
    new-instance v4, Lcom/cerience/reader/pdf/CMapCache;

    invoke-direct {v4}, Lcom/cerience/reader/pdf/CMapCache;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->cMapCache:Lcom/cerience/reader/pdf/CMapCache;

    .line 269
    const/4 v2, 0x0

    :goto_1
    sget-object v4, Lcom/cerience/reader/pdf/NameToUnicodeTable;->tab:[Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    array-length v4, v4

    if-lt v2, v4, :cond_3

    .line 275
    new-instance v3, Lcom/cerience/reader/pdf/TableUnicodeMap;

    const-string v4, "Latin1"

    .line 276
    sget-object v5, Lcom/cerience/reader/pdf/UnicodeMapTables;->latin1UnicodeMapRanges:[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    .line 275
    invoke-direct {v3, v4, v7, v5}, Lcom/cerience/reader/pdf/TableUnicodeMap;-><init>(Ljava/lang/String;Z[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;)V

    .line 277
    .local v3, "map":Lcom/cerience/reader/pdf/UnicodeMap;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/UnicodeMap;->getEncodingName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    new-instance v3, Lcom/cerience/reader/pdf/TableUnicodeMap;

    .end local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    const-string v4, "ASCII7"

    .line 279
    sget-object v5, Lcom/cerience/reader/pdf/UnicodeMapTables;->ascii7UnicodeMapRanges:[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    .line 278
    invoke-direct {v3, v4, v7, v5}, Lcom/cerience/reader/pdf/TableUnicodeMap;-><init>(Ljava/lang/String;Z[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;)V

    .line 280
    .restart local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/UnicodeMap;->getEncodingName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    new-instance v3, Lcom/cerience/reader/pdf/TableUnicodeMap;

    .end local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    const-string v4, "Symbol"

    .line 282
    sget-object v5, Lcom/cerience/reader/pdf/UnicodeMapTables;->symbolUnicodeMapRanges:[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    .line 281
    invoke-direct {v3, v4, v7, v5}, Lcom/cerience/reader/pdf/TableUnicodeMap;-><init>(Ljava/lang/String;Z[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;)V

    .line 283
    .restart local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/UnicodeMap;->getEncodingName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    new-instance v3, Lcom/cerience/reader/pdf/TableUnicodeMap;

    .end local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    const-string v4, "ZapfDingbats"

    .line 285
    sget-object v5, Lcom/cerience/reader/pdf/UnicodeMapTables;->zapfDingbatsUnicodeMapRanges:[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;

    .line 284
    invoke-direct {v3, v4, v7, v5}, Lcom/cerience/reader/pdf/TableUnicodeMap;-><init>(Ljava/lang/String;Z[Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;)V

    .line 286
    .restart local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/UnicodeMap;->getEncodingName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    new-instance v3, Lcom/cerience/reader/pdf/UTF8UnicodeMap;

    .end local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    invoke-direct {v3}, Lcom/cerience/reader/pdf/UTF8UnicodeMap;-><init>()V

    .line 288
    .restart local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/UnicodeMap;->getEncodingName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    new-instance v3, Lcom/cerience/reader/pdf/UCS2UnicodeMap;

    .end local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    invoke-direct {v3}, Lcom/cerience/reader/pdf/UCS2UnicodeMap;-><init>()V

    .line 290
    .restart local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/UnicodeMap;->getEncodingName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    const/4 v0, 0x0

    .line 294
    .local v0, "f":Ljava/io/RandomAccessFile;
    if-eqz p1, :cond_0

    .line 296
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v1, p1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 297
    .end local v0    # "f":Ljava/io/RandomAccessFile;
    .local v1, "f":Ljava/io/RandomAccessFile;
    :try_start_1
    invoke-direct {p0, p1, v1}, Lcom/cerience/reader/pdf/GlobalParams;->parseFile(Ljava/lang/String;Ljava/io/RandomAccessFile;)V

    .line 298
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    .line 303
    .end local v1    # "f":Ljava/io/RandomAccessFile;
    .restart local v0    # "f":Ljava/io/RandomAccessFile;
    :cond_0
    :goto_2
    return-void

    .line 216
    .end local v0    # "f":Ljava/io/RandomAccessFile;
    .end local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    :cond_1
    sget-object v4, Lcom/cerience/reader/pdf/FontEncodingTables;->macRomanEncoding:[Ljava/lang/String;

    aget-object v4, v4, v2

    if-eqz v4, :cond_2

    .line 217
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->macRomanReverseMap:Lcom/cerience/reader/pdf/NameToCharCode;

    sget-object v5, Lcom/cerience/reader/pdf/FontEncodingTables;->macRomanEncoding:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5, v2}, Lcom/cerience/reader/pdf/NameToCharCode;->add(Ljava/lang/String;I)V

    .line 215
    :cond_2
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0

    .line 270
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->nameToUnicode:Lcom/cerience/reader/pdf/NameToCharCode;

    sget-object v5, Lcom/cerience/reader/pdf/NameToUnicodeTable;->tab:[Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    aget-object v5, v5, v2

    iget-object v5, v5, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;->name:Ljava/lang/String;

    .line 271
    sget-object v6, Lcom/cerience/reader/pdf/NameToUnicodeTable;->tab:[Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    aget-object v6, v6, v2

    iget v6, v6, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;->u:I

    .line 270
    invoke-virtual {v4, v5, v6}, Lcom/cerience/reader/pdf/NameToCharCode;->add(Ljava/lang/String;I)V

    .line 269
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 300
    .restart local v0    # "f":Ljava/io/RandomAccessFile;
    .restart local v3    # "map":Lcom/cerience/reader/pdf/UnicodeMap;
    :catch_0
    move-exception v4

    goto :goto_2

    .end local v0    # "f":Ljava/io/RandomAccessFile;
    .restart local v1    # "f":Ljava/io/RandomAccessFile;
    :catch_1
    move-exception v4

    move-object v0, v1

    .end local v1    # "f":Ljava/io/RandomAccessFile;
    .restart local v0    # "f":Ljava/io/RandomAccessFile;
    goto :goto_2

    .line 299
    :catch_2
    move-exception v4

    goto :goto_2

    .end local v0    # "f":Ljava/io/RandomAccessFile;
    .restart local v1    # "f":Ljava/io/RandomAccessFile;
    :catch_3
    move-exception v4

    move-object v0, v1

    .end local v1    # "f":Ljava/io/RandomAccessFile;
    .restart local v0    # "f":Ljava/io/RandomAccessFile;
    goto :goto_2
.end method

.method private getUnicodeMap2(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;
    .locals 2
    .param p1, "encodingName"    # Ljava/lang/String;

    .prologue
    .line 1082
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GlobalParams;->getResidentUnicodeMap(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;

    move-result-object v0

    .local v0, "map":Lcom/cerience/reader/pdf/UnicodeMap;
    if-nez v0, :cond_0

    .line 1083
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeMapCache:Lcom/cerience/reader/pdf/UnicodeMapCache;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/UnicodeMapCache;->getUnicodeMap(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;

    move-result-object v0

    .line 1085
    :cond_0
    return-object v0
.end method

.method static init(Ljava/lang/String;)V
    .locals 1
    .param p0, "cfgFileName"    # Ljava/lang/String;

    .prologue
    .line 201
    new-instance v0, Lcom/cerience/reader/pdf/GlobalParams;

    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/GlobalParams;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    .line 205
    return-void
.end method

.method private parseCIDToUnicode(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 5
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 519
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    .line 520
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad \'cidToUnicode\' config file command ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 521
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 520
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 527
    :goto_0
    return-void

    .line 524
    :cond_0
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 525
    .local v0, "collection":Ljava/lang/String;
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 526
    .local v1, "name":Ljava/lang/String;
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodes:Ljava/util/Hashtable;

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private parseCMapDir(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 6
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 560
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    .line 561
    const/4 v3, -0x1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Bad \'cMapDir\' config file command ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 562
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 561
    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 572
    :goto_0
    return-void

    .line 565
    :cond_0
    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 566
    .local v0, "collection":Ljava/lang/String;
    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 567
    .local v1, "dir":Ljava/lang/String;
    iget-object v3, p0, Lcom/cerience/reader/pdf/GlobalParams;->cMapDirs:Ljava/util/Hashtable;

    invoke-virtual {v3, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Vector;

    .local v2, "list":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    if-nez v2, :cond_1

    .line 568
    new-instance v2, Ljava/util/Vector;

    .end local v2    # "list":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 569
    .restart local v2    # "list":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    iget-object v3, p0, Lcom/cerience/reader/pdf/GlobalParams;->cMapDirs:Ljava/util/Hashtable;

    invoke-virtual {v3, v0, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 571
    :cond_1
    invoke-virtual {v2, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private parseFile(Ljava/lang/String;Ljava/io/RandomAccessFile;)V
    .locals 5
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "f"    # Ljava/io/RandomAccessFile;

    .prologue
    .line 309
    const/4 v2, 0x1

    .line 311
    .local v2, "line":I
    :goto_0
    :try_start_0
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v0

    .local v0, "buf":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 319
    .end local v0    # "buf":Ljava/lang/String;
    :goto_1
    return-void

    .line 312
    .restart local v0    # "buf":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0, v0, p1, v2}, Lcom/cerience/reader/pdf/GlobalParams;->parseLine(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 313
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 315
    .end local v0    # "buf":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 316
    .local v1, "exc":Ljava/io/IOException;
    const/4 v3, -0x1

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method

.method private parseFontDir(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 3
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 736
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 737
    const/4 v0, -0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'fontDir\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 738
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 737
    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 742
    :goto_0
    return-void

    .line 741
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->fontDirs:Ljava/util/Vector;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private parseNameToUnicode(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 12
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 478
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v9

    const/4 v10, 0x2

    if-eq v9, v10, :cond_0

    .line 479
    const/4 v9, -0x1

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Bad \'nameToUnicode\' config file command ("

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 480
    invoke-virtual {v10, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 479
    invoke-static {v9, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 514
    :goto_0
    return-void

    .line 483
    :cond_0
    const/4 v9, 0x1

    invoke-virtual {p1, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 485
    .local v4, "name":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v9, "r"

    invoke-direct {v2, v4, v9}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 491
    .local v2, "f":Ljava/io/RandomAccessFile;
    const/4 v3, 0x1

    .line 492
    .local v3, "line2":I
    :goto_1
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readLine()Ljava/lang/String;

    move-result-object v0

    .local v0, "buf":Ljava/lang/String;
    if-nez v0, :cond_1

    .line 510
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 511
    .end local v0    # "buf":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 512
    .local v1, "exc":Ljava/io/IOException;
    const/4 v9, -0x1

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 486
    .end local v1    # "exc":Ljava/io/IOException;
    .end local v2    # "f":Ljava/io/RandomAccessFile;
    .end local v3    # "line2":I
    :catch_1
    move-exception v1

    .line 487
    .local v1, "exc":Ljava/io/FileNotFoundException;
    const/4 v9, -0x1

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Couldn\'t open \'nameToUnicode\' file \'"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\'"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 493
    .end local v1    # "exc":Ljava/io/FileNotFoundException;
    .restart local v0    # "buf":Ljava/lang/String;
    .restart local v2    # "f":Ljava/io/RandomAccessFile;
    .restart local v3    # "line2":I
    :cond_1
    :try_start_2
    new-instance v5, Ljava/util/StringTokenizer;

    const-string v9, " \t\r\n"

    invoke-direct {v5, v0, v9}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    .local v5, "st":Ljava/util/StringTokenizer;
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v9

    const/4 v10, 0x2

    if-lt v9, v10, :cond_2

    .line 495
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v6

    .line 496
    .local v6, "tok1":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    move-result-object v7

    .line 498
    .local v7, "tok2":Ljava/lang/String;
    const/16 v9, 0x10

    :try_start_3
    invoke-static {v6, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v8

    .line 499
    .local v8, "u":I
    iget-object v9, p0, Lcom/cerience/reader/pdf/GlobalParams;->nameToUnicode:Lcom/cerience/reader/pdf/NameToCharCode;

    invoke-virtual {v9, v7, v8}, Lcom/cerience/reader/pdf/NameToCharCode;->add(Ljava/lang/String;I)V
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 508
    .end local v6    # "tok1":Ljava/lang/String;
    .end local v7    # "tok2":Ljava/lang/String;
    .end local v8    # "u":I
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 500
    .restart local v6    # "tok1":Ljava/lang/String;
    .restart local v7    # "tok2":Ljava/lang/String;
    :catch_2
    move-exception v1

    .line 501
    .local v1, "exc":Ljava/lang/NumberFormatException;
    const/4 v9, -0x1

    :try_start_4
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Bad line in \'nameToUnicode\' file ("

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 502
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 501
    invoke-static {v9, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_2

    .line 505
    .end local v1    # "exc":Ljava/lang/NumberFormatException;
    .end local v6    # "tok1":Ljava/lang/String;
    .end local v7    # "tok2":Ljava/lang/String;
    :cond_2
    const/4 v9, -0x1

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Bad line in \'nameToUnicode\' file ("

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 506
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 505
    invoke-static {v9, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2
.end method

.method private parsePSFile(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 3
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 657
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 658
    const/4 v0, -0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'psFile\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 659
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 658
    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 663
    :goto_0
    return-void

    .line 662
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFile:Ljava/lang/String;

    goto :goto_0
.end method

.method private parsePSFont(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 5
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 668
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    .line 669
    const/4 v1, -0x1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Bad \'psFont\' config file command ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 670
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 669
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 676
    :goto_0
    return-void

    .line 673
    :cond_0
    new-instance v0, Lcom/cerience/reader/pdf/PSFontParam;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x0

    .line 674
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v4, 0x0

    .line 673
    invoke-direct {v0, v1, v3, v2, v4}, Lcom/cerience/reader/pdf/PSFontParam;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 675
    .local v0, "param":Lcom/cerience/reader/pdf/PSFontParam;
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts:Ljava/util/Hashtable;

    iget-object v2, v0, Lcom/cerience/reader/pdf/PSFontParam;->pdfFontName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private parsePSFont16(Ljava/lang/String;Ljava/util/Vector;Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 6
    .param p1, "cmdName"    # Ljava/lang/String;
    .param p4, "fileName"    # Ljava/lang/String;
    .param p5, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/PSFontParam;",
            ">;",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .local p2, "fontList":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/PSFontParam;>;"
    .local p3, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v5, -0x1

    .line 684
    invoke-virtual {p3}, Ljava/util/Vector;->size()I

    move-result v3

    const/4 v4, 0x5

    if-eq v3, v4, :cond_0

    .line 685
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' config file command ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 686
    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 685
    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 703
    :goto_0
    return-void

    .line 689
    :cond_0
    const/4 v3, 0x2

    invoke-virtual {p3, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 690
    .local v1, "tok":Ljava/lang/String;
    const-string v3, "H"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 691
    const/4 v2, 0x0

    .line 699
    .local v2, "wMode":I
    :goto_1
    new-instance v0, Lcom/cerience/reader/pdf/PSFontParam;

    const/4 v3, 0x1

    invoke-virtual {p3, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 700
    const/4 v4, 0x3

    invoke-virtual {p3, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 701
    const/4 v5, 0x4

    invoke-virtual {p3, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 699
    invoke-direct {v0, v3, v2, v4, v5}, Lcom/cerience/reader/pdf/PSFontParam;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 702
    .local v0, "param":Lcom/cerience/reader/pdf/PSFontParam;
    invoke-virtual {p2, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 692
    .end local v0    # "param":Lcom/cerience/reader/pdf/PSFontParam;
    .end local v2    # "wMode":I
    :cond_1
    const-string v3, "V"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 693
    const/4 v2, 0x1

    .line 694
    .restart local v2    # "wMode":I
    goto :goto_1

    .line 695
    .end local v2    # "wMode":I
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' config file command ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 696
    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 695
    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private parsePSLevel(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 5
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v4, 0x2

    const/4 v2, 0x1

    const/4 v3, -0x1

    .line 632
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    if-eq v1, v4, :cond_0

    .line 633
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'psLevel\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 634
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 633
    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 654
    :goto_0
    return-void

    .line 637
    :cond_0
    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 638
    .local v0, "tok":Ljava/lang/String;
    const-string v1, "level1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 639
    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    goto :goto_0

    .line 640
    :cond_1
    const-string v1, "level1sep"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 641
    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    goto :goto_0

    .line 642
    :cond_2
    const-string v1, "level2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 643
    const/4 v1, 0x3

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    goto :goto_0

    .line 644
    :cond_3
    const-string v1, "level2sep"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 645
    const/4 v1, 0x4

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    goto :goto_0

    .line 646
    :cond_4
    const-string v1, "level3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 647
    const/4 v1, 0x5

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    goto :goto_0

    .line 648
    :cond_5
    const-string v1, "level3Sep"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 649
    const/4 v1, 0x6

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I

    goto :goto_0

    .line 651
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'psLevel\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 652
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 651
    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private parsePSPaperSize(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 6
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v5, 0x2

    const/4 v3, 0x1

    const/4 v4, -0x1

    .line 587
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    if-ne v2, v5, :cond_1

    .line 588
    invoke-virtual {p1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 589
    .local v1, "tok":Ljava/lang/String;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GlobalParams;->setPSPaperSize(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 590
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Bad \'psPaperSize\' config file command ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 591
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 590
    invoke-static {v4, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 610
    .end local v1    # "tok":Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 593
    :cond_1
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    .line 595
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p1, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 596
    .restart local v1    # "tok":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 597
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "tok":Ljava/lang/String;
    check-cast v1, Ljava/lang/String;

    .line 598
    .restart local v1    # "tok":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    .line 599
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I

    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I

    .line 600
    iget v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I

    .line 601
    iget v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 602
    .end local v1    # "tok":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 603
    .local v0, "exc":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Bad \'psPaperSize\' config file command ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 604
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 603
    invoke-static {v4, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 607
    .end local v0    # "exc":Ljava/lang/NumberFormatException;
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Bad \'psPaperSize\' config file command ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 608
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 607
    invoke-static {v4, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private parseTextEOL(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 5
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v4, 0x2

    const/4 v2, 0x1

    const/4 v3, -0x1

    .line 717
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    if-eq v1, v4, :cond_0

    .line 718
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'textEOL\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 719
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 718
    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 733
    :goto_0
    return-void

    .line 722
    :cond_0
    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 723
    .local v0, "tok":Ljava/lang/String;
    const-string v1, "unix"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 724
    iput v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I

    goto :goto_0

    .line 725
    :cond_1
    const-string v1, "dos"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 726
    iput v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I

    goto :goto_0

    .line 727
    :cond_2
    const-string v1, "mac"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 728
    const/4 v1, 0x3

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I

    goto :goto_0

    .line 730
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'textEOL\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 731
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 730
    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method private parseTextEncoding(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 3
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 706
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 707
    const/4 v0, -0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'textEncoding\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 708
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 707
    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 712
    :goto_0
    return-void

    .line 711
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEncoding:Ljava/lang/String;

    goto :goto_0
.end method

.method private parseToUnicodeDir(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 3
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 576
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 577
    const/4 v0, -0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'toUnicodeDir\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 578
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 577
    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 582
    :goto_0
    return-void

    .line 581
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->toUnicodeDirs:Ljava/util/Vector;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private parseUnicodeMap(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 5
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 546
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    .line 547
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad \'unicodeMap\' config file command ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 548
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 547
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 554
    :goto_0
    return-void

    .line 551
    :cond_0
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 552
    .local v0, "encodingName":Ljava/lang/String;
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 553
    .local v1, "name":Ljava/lang/String;
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private parseUnicodeToUnicode(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 5
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 533
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    .line 534
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad \'unicodeToUnicode\' config file command ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 535
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 534
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 541
    :goto_0
    return-void

    .line 538
    :cond_0
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 539
    .local v1, "font":Ljava/lang/String;
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 540
    .local v0, "file":Ljava/lang/String;
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodes:Ljava/util/Hashtable;

    invoke-virtual {v2, v1, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z
    .locals 5
    .param p1, "cmdName"    # Ljava/lang/String;
    .param p2, "curVal"    # Z
    .param p4, "fileName"    # Ljava/lang/String;
    .param p5, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)Z"
        }
    .end annotation

    .prologue
    .local p3, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v1, 0x1

    const/4 v4, -0x1

    .line 748
    invoke-virtual {p3}, Ljava/util/Vector;->size()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 749
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' config file command ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 750
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 749
    invoke-static {v4, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 761
    .end local p2    # "curVal":Z
    :goto_0
    return p2

    .line 753
    .restart local p2    # "curVal":Z
    :cond_0
    invoke-virtual {p3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 754
    .local v0, "tok":Ljava/lang/String;
    const-string v2, "yes"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move p2, v1

    .line 755
    goto :goto_0

    .line 756
    :cond_1
    const-string v1, "no"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 757
    const/4 p2, 0x0

    goto :goto_0

    .line 759
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' config file command ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 760
    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 759
    invoke-static {v4, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method declared-synchronized addToCache(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    .locals 1
    .param p1, "ctu"    # Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .prologue
    .line 1013
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1014
    monitor-exit p0

    return-void

    .line 1013
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized findCMapFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/RandomAccessFile;
    .locals 7
    .param p1, "collection"    # Ljava/lang/String;
    .param p2, "cMapName"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 814
    monitor-enter p0

    :try_start_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/GlobalParams;->cMapDirs:Ljava/util/Hashtable;

    invoke-virtual {v5, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Vector;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .local v4, "list":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    if-nez v4, :cond_0

    move-object v0, v6

    .line 826
    :goto_0
    monitor-exit p0

    return-object v0

    .line 817
    :cond_0
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    :try_start_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v5

    if-lt v3, v5, :cond_1

    move-object v0, v6

    .line 826
    goto :goto_0

    .line 818
    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v2, v5, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 819
    .local v2, "filePath":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v1

    .line 821
    .local v1, "fileName":Ljava/lang/String;
    :try_start_2
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v5, "r"

    invoke-direct {v0, v1, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 822
    .local v0, "f":Ljava/io/RandomAccessFile;
    goto :goto_0

    .line 823
    .end local v0    # "f":Ljava/io/RandomAccessFile;
    :catch_0
    move-exception v5

    .line 817
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 814
    .end local v1    # "fileName":Ljava/lang/String;
    .end local v2    # "filePath":Ljava/io/File;
    .end local v3    # "i":I
    .end local v4    # "list":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    :catchall_0
    move-exception v5

    monitor-exit p0

    throw v5
.end method

.method declared-synchronized findFontFile(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "fontName"    # Ljava/lang/String;
    .param p2, "exts"    # [Ljava/lang/String;

    .prologue
    .line 977
    monitor-enter p0

    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->fontDirs:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v6

    if-lt v4, v6, :cond_0

    .line 993
    const/4 v2, 0x0

    :goto_1
    monitor-exit p0

    return-object v2

    .line 978
    :cond_0
    :try_start_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/GlobalParams;->fontDirs:Ljava/util/Vector;

    invoke-virtual {v6, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 979
    .local v0, "dir":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_2
    array-length v6, p2

    if-lt v5, v6, :cond_1

    .line 977
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 980
    :cond_1
    new-instance v3, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v7, p2, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 981
    .local v3, "filePath":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v2

    .line 983
    .local v2, "fileName":Ljava/lang/String;
    :try_start_2
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v1, v2, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 985
    .local v1, "f":Ljava/io/RandomAccessFile;
    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 986
    :catch_0
    move-exception v6

    goto :goto_1

    .line 989
    .end local v1    # "f":Ljava/io/RandomAccessFile;
    :catch_1
    move-exception v6

    .line 979
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 977
    .end local v0    # "dir":Ljava/lang/String;
    .end local v2    # "fileName":Ljava/lang/String;
    .end local v3    # "filePath":Ljava/io/File;
    .end local v5    # "j":I
    :catchall_0
    move-exception v6

    monitor-exit p0

    throw v6
.end method

.method declared-synchronized findToUnicodeFile(Ljava/lang/String;)Ljava/io/RandomAccessFile;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 835
    monitor-enter p0

    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    :try_start_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->toUnicodeDirs:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v4

    if-lt v3, v4, :cond_0

    .line 844
    const/4 v0, 0x0

    :goto_1
    monitor-exit p0

    return-object v0

    .line 836
    :cond_0
    :try_start_1
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->toUnicodeDirs:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {v2, v4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 837
    .local v2, "filePath":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v1

    .line 839
    .local v1, "fileName":Ljava/lang/String;
    :try_start_2
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v0, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 840
    .local v0, "f":Ljava/io/RandomAccessFile;
    goto :goto_1

    .line 841
    .end local v0    # "f":Ljava/io/RandomAccessFile;
    :catch_0
    move-exception v4

    .line 835
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .end local v1    # "fileName":Ljava/lang/String;
    .end local v2    # "filePath":Ljava/io/File;
    :catchall_0
    move-exception v4

    monitor-exit p0

    throw v4
.end method

.method declared-synchronized getBaseDir()Ljava/lang/String;
    .locals 1

    .prologue
    .line 780
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->baseDir:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getCIDToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 2
    .param p1, "collection"    # Ljava/lang/String;
    .param p2, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 1019
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->getCharCodeToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    .line 1020
    .local v0, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 1021
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->getCharCodeToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1025
    const-string v1, "Adobe-CNS1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1026
    invoke-static {p1}, Lcom/cerience/reader/pdf/CidToUnicodeTableC1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1027
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1044
    :cond_0
    :goto_0
    monitor-exit p0

    return-object v0

    .line 1029
    :cond_1
    :try_start_1
    const-string v1, "Adobe-GB1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1030
    invoke-static {p1}, Lcom/cerience/reader/pdf/CidToUnicodeTableG1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1031
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1019
    .end local v0    # "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1

    .line 1033
    .restart local v0    # "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_2
    :try_start_2
    const-string v1, "Adobe-Japan1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1034
    invoke-static {p1}, Lcom/cerience/reader/pdf/CidToUnicodeTableJ1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1035
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V

    goto :goto_0

    .line 1037
    :cond_3
    const-string v1, "Adobe-Korea1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1038
    invoke-static {p1}, Lcom/cerience/reader/pdf/CidToUnicodeTableK1;->getCidToUnicodeTable(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1039
    iget-object v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->cidToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method declared-synchronized getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;
    .locals 1
    .param p1, "collection"    # Ljava/lang/String;
    .param p2, "cMapName"    # Ljava/lang/String;

    .prologue
    .line 1089
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->cMapCache:Lcom/cerience/reader/pdf/CMapCache;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/pdf/CMapCache;->getCMap(Ljava/lang/String;Ljava/lang/String;)Lcom/cerience/reader/pdf/CMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getErrQuiet()Z
    .locals 1

    .prologue
    .line 1009
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->errQuiet:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getMacRomanCharCode(Ljava/lang/String;)I
    .locals 1
    .param p1, "charName"    # Ljava/lang/String;

    .prologue
    .line 776
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->macRomanReverseMap:Lcom/cerience/reader/pdf/NameToCharCode;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/NameToCharCode;->lookup(Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getMapNumericCharNames()Z
    .locals 1

    .prologue
    .line 997
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapNumericCharNames:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getMapUnknownCharNames()Z
    .locals 1

    .prologue
    .line 1001
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapUnknownCharNames:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSASCIIHex()Z
    .locals 1

    .prologue
    .line 952
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psASCIIHex:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSCenter()Z
    .locals 1

    .prologue
    .line 888
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCenter:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSCrop()Z
    .locals 1

    .prologue
    .line 876
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCrop:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSDuplex()Z
    .locals 1

    .prologue
    .line 892
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psDuplex:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSEmbedCIDPostScript()Z
    .locals 1

    .prologue
    .line 936
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDPostScript:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSEmbedCIDTrueType()Z
    .locals 1

    .prologue
    .line 940
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDTrueType:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSEmbedTrueType()Z
    .locals 1

    .prologue
    .line 932
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedTrueType:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSEmbedType1()Z
    .locals 1

    .prologue
    .line 928
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedType1:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSExpandSmaller()Z
    .locals 1

    .prologue
    .line 880
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psExpandSmaller:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSFile()Ljava/lang/String;
    .locals 1

    .prologue
    .line 848
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFile:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSFont(Ljava/lang/String;)Lcom/cerience/reader/pdf/PSFontParam;
    .locals 1
    .param p1, "fontName"    # Ljava/lang/String;

    .prologue
    .line 900
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/PSFontParam;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSFont16(Ljava/lang/String;Ljava/lang/String;I)Lcom/cerience/reader/pdf/PSFontParam;
    .locals 3
    .param p1, "fontName"    # Ljava/lang/String;
    .param p2, "collection"    # Ljava/lang/String;
    .param p3, "wMode"    # I

    .prologue
    .line 908
    monitor-enter p0

    if-eqz p1, :cond_0

    .line 909
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psNamedFonts16:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_3

    .line 916
    .end local v0    # "i":I
    :cond_0
    if-eqz p2, :cond_1

    .line 917
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts16:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-lt v0, v2, :cond_5

    .line 924
    .end local v0    # "i":I
    :cond_1
    const/4 v1, 0x0

    :cond_2
    monitor-exit p0

    return-object v1

    .line 910
    .restart local v0    # "i":I
    :cond_3
    :try_start_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psNamedFonts16:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PSFontParam;

    .line 911
    .local v1, "p":Lcom/cerience/reader/pdf/PSFontParam;
    iget-object v2, v1, Lcom/cerience/reader/pdf/PSFontParam;->pdfFontName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget v2, v1, Lcom/cerience/reader/pdf/PSFontParam;->wMode:I

    if-eq v2, p3, :cond_2

    .line 909
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 918
    .end local v1    # "p":Lcom/cerience/reader/pdf/PSFontParam;
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts16:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PSFontParam;

    .line 919
    .restart local v1    # "p":Lcom/cerience/reader/pdf/PSFontParam;
    iget-object v2, v1, Lcom/cerience/reader/pdf/PSFontParam;->pdfFontName:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget v2, v1, Lcom/cerience/reader/pdf/PSFontParam;->wMode:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v2, p3, :cond_2

    .line 917
    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 908
    .end local v1    # "p":Lcom/cerience/reader/pdf/PSFontParam;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method declared-synchronized getPSImageableAreaLLX()I
    .locals 1

    .prologue
    .line 860
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSImageableAreaLLY()I
    .locals 1

    .prologue
    .line 864
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSImageableAreaURX()I
    .locals 1

    .prologue
    .line 868
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSImageableAreaURY()I
    .locals 1

    .prologue
    .line 872
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSLevel()I
    .locals 1

    .prologue
    .line 896
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSOPI()Z
    .locals 1

    .prologue
    .line 948
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psOPI:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSPaperHeight()I
    .locals 1

    .prologue
    .line 856
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSPaperWidth()I
    .locals 1

    .prologue
    .line 852
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSPreload()Z
    .locals 1

    .prologue
    .line 944
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPreload:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPSShrinkLarger()Z
    .locals 1

    .prologue
    .line 884
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psShrinkLarger:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getPrintCommands()Z
    .locals 1

    .prologue
    .line 1005
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->printCommands:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getResidentUnicodeMap(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;
    .locals 1
    .param p1, "encodingName"    # Ljava/lang/String;

    .prologue
    .line 788
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->residentUnicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/UnicodeMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getTextEOL()I
    .locals 1

    .prologue
    .line 960
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getTextEncoding()Lcom/cerience/reader/pdf/UnicodeMap;
    .locals 1

    .prologue
    .line 1093
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEncoding:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/GlobalParams;->getUnicodeMap2(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getTextEncodingName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 956
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEncoding:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getTextKeepTinyChars()Z
    .locals 1

    .prologue
    .line 968
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textKeepTinyChars:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getTextPageBreaks()Z
    .locals 1

    .prologue
    .line 964
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textPageBreaks:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getUnicodeMap(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;
    .locals 1
    .param p1, "encodingName"    # Ljava/lang/String;

    .prologue
    .line 1076
    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/GlobalParams;->getUnicodeMap2(Ljava/lang/String;)Lcom/cerience/reader/pdf/UnicodeMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getUnicodeMapFile(Ljava/lang/String;)Ljava/io/RandomAccessFile;
    .locals 5
    .param p1, "encodingName"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 795
    monitor-enter p0

    :try_start_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeMaps:Ljava/util/Hashtable;

    invoke-virtual {v4, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .local v2, "fileName":Ljava/lang/String;
    if-nez v2, :cond_0

    move-object v1, v3

    .line 803
    :goto_0
    monitor-exit p0

    return-object v1

    .line 799
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v1, v2, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .local v1, "f":Ljava/io/RandomAccessFile;
    goto :goto_0

    .line 800
    .end local v1    # "f":Ljava/io/RandomAccessFile;
    :catch_0
    move-exception v0

    .local v0, "exc":Ljava/io/FileNotFoundException;
    move-object v1, v3

    .line 801
    goto :goto_0

    .line 795
    .end local v0    # "exc":Ljava/io/FileNotFoundException;
    .end local v2    # "fileName":Ljava/lang/String;
    :catchall_0
    move-exception v3

    monitor-exit p0

    throw v3
.end method

.method declared-synchronized getUnicodeToUnicode(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 7
    .param p1, "fontName"    # Ljava/lang/String;

    .prologue
    .line 1052
    monitor-enter p0

    const/4 v3, 0x0

    .line 1053
    .local v3, "fileName":Ljava/lang/String;
    :try_start_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodes:Ljava/util/Hashtable;

    invoke-virtual {v5}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v2

    .line 1054
    .local v2, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :cond_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1061
    :goto_0
    if-eqz v3, :cond_3

    .line 1062
    iget-object v5, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    const/4 v6, 0x0

    invoke-virtual {v5, v3, v6}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->getCharCodeToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v1

    .local v1, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    if-nez v1, :cond_1

    .line 1064
    invoke-static {v3}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseUnicodeToUnicode(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1066
    iget-object v5, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodeCache:Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;

    invoke-virtual {v5, v1}, Lcom/cerience/reader/pdf/CharCodeToUnicodeCache;->add(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1072
    :cond_1
    :goto_1
    monitor-exit p0

    return-object v1

    .line 1055
    .end local v1    # "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_2
    :try_start_1
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1056
    .local v4, "fontPattern":Ljava/lang/String;
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_0

    .line 1057
    iget-object v5, p0, Lcom/cerience/reader/pdf/GlobalParams;->unicodeToUnicodes:Ljava/util/Hashtable;

    invoke-virtual {v5, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v0, v5

    check-cast v0, Ljava/lang/String;

    move-object v3, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1058
    goto :goto_0

    .line 1070
    .end local v4    # "fontPattern":Ljava/lang/String;
    :cond_3
    const/4 v1, 0x0

    .restart local v1    # "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    goto :goto_1

    .line 1052
    .end local v1    # "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :catchall_0
    move-exception v5

    monitor-exit p0

    throw v5
.end method

.method public declared-synchronized mapNameToUnicode(Ljava/lang/String;)I
    .locals 1
    .param p1, "charName"    # Ljava/lang/String;

    .prologue
    .line 784
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->nameToUnicode:Lcom/cerience/reader/pdf/NameToCharCode;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/NameToCharCode;->lookup(Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method parseLine(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 12
    .param p1, "buf"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I

    .prologue
    const/4 v4, 0x0

    const/4 v2, -0x1

    .line 328
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    .line 329
    .local v3, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v9, 0x0

    .line 330
    .local v9, "i1":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v9, v0, :cond_3

    .line 352
    :cond_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 353
    invoke-virtual {v3, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 354
    invoke-virtual {v3, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 355
    .local v6, "cmd":Ljava/lang/String;
    const-string v0, "include"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 356
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 357
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 359
    .local v11, "incFile":Ljava/lang/String;
    :try_start_0
    new-instance v8, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v8, v11, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    .local v8, "f2":Ljava/io/RandomAccessFile;
    invoke-direct {p0, v11, v8}, Lcom/cerience/reader/pdf/GlobalParams;->parseFile(Ljava/lang/String;Ljava/io/RandomAccessFile;)V

    .line 361
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 468
    .end local v6    # "cmd":Ljava/lang/String;
    .end local v8    # "f2":Ljava/io/RandomAccessFile;
    .end local v11    # "incFile":Ljava/lang/String;
    :cond_1
    :goto_1
    return-void

    .line 333
    :cond_2
    add-int/lit8 v9, v9, 0x1

    .line 332
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v9, v0, :cond_4

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 334
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v9, v0, :cond_0

    .line 337
    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_5

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x27

    if-ne v0, v1, :cond_9

    .line 338
    :cond_5
    add-int/lit8 v10, v9, 0x1

    .line 339
    .local v10, "i2":I
    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v10, v0, :cond_6

    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v0, v1, :cond_8

    .line 341
    :cond_6
    add-int/lit8 v9, v9, 0x1

    .line 347
    :cond_7
    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 348
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v10, v0, :cond_a

    add-int/lit8 v9, v10, 0x1

    :goto_3
    goto/16 :goto_0

    .line 340
    :cond_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 343
    .end local v10    # "i2":I
    :cond_9
    add-int/lit8 v10, v9, 0x1

    .line 344
    .restart local v10    # "i2":I
    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v10, v0, :cond_7

    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v0

    if-nez v0, :cond_7

    .line 345
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_a
    move v9, v10

    .line 348
    goto :goto_3

    .line 362
    .end local v10    # "i2":I
    .restart local v6    # "cmd":Ljava/lang/String;
    .restart local v11    # "incFile":Ljava/lang/String;
    :catch_0
    move-exception v7

    .line 363
    .local v7, "exc":Ljava/io/FileNotFoundException;
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Couldn\'t find included config file: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 364
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-static {v2, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 365
    .end local v7    # "exc":Ljava/io/FileNotFoundException;
    :catch_1
    move-exception v7

    .line 366
    .local v7, "exc":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 369
    .end local v7    # "exc":Ljava/io/IOException;
    .end local v11    # "incFile":Ljava/lang/String;
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bad \'include\' config file command ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 370
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-static {v2, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 372
    :cond_c
    const-string v0, "nameToUnicode"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 373
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseNameToUnicode(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 374
    :cond_d
    const-string v0, "cidToUnicode"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 375
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseCIDToUnicode(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 376
    :cond_e
    const-string v0, "unicodeToUnicode"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 377
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseUnicodeToUnicode(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 378
    :cond_f
    const-string v0, "unicodeMap"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 379
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseUnicodeMap(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 380
    :cond_10
    const-string v0, "cMapDir"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 381
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseCMapDir(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 382
    :cond_11
    const-string v0, "toUnicodeDir"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 383
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseToUnicodeDir(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 384
    :cond_12
    const-string v0, "psFile"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 385
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSFile(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 386
    :cond_13
    const-string v0, "psFont"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 387
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSFont(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 388
    :cond_14
    const-string v0, "psNamedFont16"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 389
    const-string v1, "psNamedFont16"

    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psNamedFonts16:Ljava/util/Vector;

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSFont16(Ljava/lang/String;Ljava/util/Vector;Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 391
    :cond_15
    const-string v0, "psFont16"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 392
    const-string v1, "psFont16"

    iget-object v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFonts16:Ljava/util/Vector;

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSFont16(Ljava/lang/String;Ljava/util/Vector;Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 393
    :cond_16
    const-string v0, "psPaperSize"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 394
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSPaperSize(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 395
    :cond_17
    const-string v0, "psImageableArea"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 396
    invoke-virtual {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSImageableArea(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 397
    :cond_18
    const-string v0, "psCrop"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 398
    const-string v1, "psCrop"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCrop:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCrop:Z

    goto/16 :goto_1

    .line 399
    :cond_19
    const-string v0, "psExpandSmaller"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 400
    const-string v1, "psExpandSmaller"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psExpandSmaller:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psExpandSmaller:Z

    goto/16 :goto_1

    .line 402
    :cond_1a
    const-string v0, "psShrinkLarger"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 403
    const-string v1, "psShrinkLarger"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psShrinkLarger:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psShrinkLarger:Z

    goto/16 :goto_1

    .line 405
    :cond_1b
    const-string v0, "psCenter"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 406
    const-string v1, "psCenter"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCenter:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCenter:Z

    goto/16 :goto_1

    .line 408
    :cond_1c
    const-string v0, "psDuplex"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 409
    const-string v1, "psDuplex"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psDuplex:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psDuplex:Z

    goto/16 :goto_1

    .line 411
    :cond_1d
    const-string v0, "psLevel"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 412
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parsePSLevel(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 413
    :cond_1e
    const-string v0, "psEmbedType1Fonts"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 414
    const-string v1, "psEmbedType1"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedType1:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedType1:Z

    goto/16 :goto_1

    .line 416
    :cond_1f
    const-string v0, "psEmbedTrueTypeFonts"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 417
    const-string v1, "psEmbedTrueType"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedTrueType:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedTrueType:Z

    goto/16 :goto_1

    .line 419
    :cond_20
    const-string v0, "psEmbedCIDPostScriptFonts"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 420
    const-string v1, "psEmbedCIDPostScript"

    .line 421
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDPostScript:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    .line 420
    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDPostScript:Z

    goto/16 :goto_1

    .line 423
    :cond_21
    const-string v0, "psEmbedCIDTrueTypeFonts"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 424
    const-string v1, "psEmbedCIDTrueType"

    .line 425
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDTrueType:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    .line 424
    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDTrueType:Z

    goto/16 :goto_1

    .line 427
    :cond_22
    const-string v0, "psPreload"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 428
    const-string v1, "psPreload"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPreload:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPreload:Z

    goto/16 :goto_1

    .line 429
    :cond_23
    const-string v0, "psOPI"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 430
    const-string v1, "psOPI"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psOPI:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psOPI:Z

    goto/16 :goto_1

    .line 431
    :cond_24
    const-string v0, "psASCIIHex"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 432
    const-string v1, "psASCIIHex"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psASCIIHex:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psASCIIHex:Z

    goto/16 :goto_1

    .line 434
    :cond_25
    const-string v0, "textEncoding"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 435
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseTextEncoding(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 436
    :cond_26
    const-string v0, "textEOL"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 437
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseTextEOL(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 438
    :cond_27
    const-string v0, "textPageBreaks"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 439
    const-string v1, "textPageBreaks"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->textPageBreaks:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textPageBreaks:Z

    goto/16 :goto_1

    .line 441
    :cond_28
    const-string v0, "textKeepTinyChars"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 442
    const-string v1, "textKeepTinyChars"

    .line 443
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->textKeepTinyChars:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    .line 442
    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->textKeepTinyChars:Z

    goto/16 :goto_1

    .line 445
    :cond_29
    const-string v0, "fontDir"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 446
    invoke-direct {p0, v3, p2, p3}, Lcom/cerience/reader/pdf/GlobalParams;->parseFontDir(Ljava/util/Vector;Ljava/lang/String;I)V

    goto/16 :goto_1

    .line 447
    :cond_2a
    const-string v0, "mapNumericCharNames"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 448
    const-string v1, "mapNumericCharNames"

    .line 449
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapNumericCharNames:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    .line 448
    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapNumericCharNames:Z

    goto/16 :goto_1

    .line 451
    :cond_2b
    const-string v0, "mapUnknownCharNames"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 452
    const-string v1, "mapUnknownCharNames"

    .line 453
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapUnknownCharNames:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    .line 452
    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapUnknownCharNames:Z

    goto/16 :goto_1

    .line 455
    :cond_2c
    const-string v0, "printCommands"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 456
    const-string v1, "printCommands"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->printCommands:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->printCommands:Z

    goto/16 :goto_1

    .line 458
    :cond_2d
    const-string v0, "errQuiet"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 459
    const-string v1, "errQuiet"

    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GlobalParams;->errQuiet:Z

    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GlobalParams;->parseYesNo(Ljava/lang/String;ZLjava/util/Vector;Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->errQuiet:Z

    goto/16 :goto_1

    .line 461
    :cond_2e
    const-string v0, "fontpath"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "fontmap"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 462
    :cond_2f
    const-string v0, "Unknown config file command"

    invoke-static {v2, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 464
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown config file command \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 465
    const-string v1, "\' ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 464
    invoke-static {v2, v0}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1
.end method

.method parsePSImageableArea(Ljava/util/Vector;Ljava/lang/String;I)V
    .locals 4
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "line"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .local p1, "tokens":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    const/4 v3, -0x1

    .line 613
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    .line 614
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'psImageableArea\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 615
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 614
    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 627
    :goto_0
    return-void

    .line 619
    :cond_0
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I

    .line 620
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I

    .line 621
    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I

    .line 622
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 623
    :catch_0
    move-exception v0

    .line 624
    .local v0, "exc":Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad \'psImageableArea\' config file command ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 625
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 624
    invoke-static {v3, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method setBaseDir(Ljava/lang/String;)V
    .locals 0
    .param p1, "dir"    # Ljava/lang/String;

    .prologue
    .line 768
    iput-object p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->baseDir:Ljava/lang/String;

    .line 769
    return-void
.end method

.method declared-synchronized setErrQuiet(Z)V
    .locals 1
    .param p1, "errQuietA"    # Z

    .prologue
    .line 1237
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->errQuiet:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1238
    monitor-exit p0

    return-void

    .line 1237
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setMapNumericCharNames(Z)V
    .locals 1
    .param p1, "map"    # Z

    .prologue
    .line 1225
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapNumericCharNames:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1226
    monitor-exit p0

    return-void

    .line 1225
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setMapUnknownCharNames(Z)V
    .locals 1
    .param p1, "map"    # Z

    .prologue
    .line 1229
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->mapUnknownCharNames:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1230
    monitor-exit p0

    return-void

    .line 1229
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSASCIIHex(Z)V
    .locals 1
    .param p1, "hex"    # Z

    .prologue
    .line 1196
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psASCIIHex:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1197
    monitor-exit p0

    return-void

    .line 1196
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSCenter(Z)V
    .locals 1
    .param p1, "center"    # Z

    .prologue
    .line 1160
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCenter:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1161
    monitor-exit p0

    return-void

    .line 1160
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSCrop(Z)V
    .locals 1
    .param p1, "crop"    # Z

    .prologue
    .line 1148
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psCrop:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1149
    monitor-exit p0

    return-void

    .line 1148
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSDuplex(Z)V
    .locals 1
    .param p1, "duplex"    # Z

    .prologue
    .line 1164
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psDuplex:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1165
    monitor-exit p0

    return-void

    .line 1164
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSEmbedCIDPostScript(Z)V
    .locals 1
    .param p1, "embed"    # Z

    .prologue
    .line 1180
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDPostScript:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1181
    monitor-exit p0

    return-void

    .line 1180
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSEmbedCIDTrueType(Z)V
    .locals 1
    .param p1, "embed"    # Z

    .prologue
    .line 1184
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedCIDTrueType:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1185
    monitor-exit p0

    return-void

    .line 1184
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSEmbedTrueType(Z)V
    .locals 1
    .param p1, "embed"    # Z

    .prologue
    .line 1176
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedTrueType:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1177
    monitor-exit p0

    return-void

    .line 1176
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSEmbedType1(Z)V
    .locals 1
    .param p1, "embed"    # Z

    .prologue
    .line 1172
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psEmbedType1:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1173
    monitor-exit p0

    return-void

    .line 1172
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSExpandSmaller(Z)V
    .locals 1
    .param p1, "expand"    # Z

    .prologue
    .line 1152
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psExpandSmaller:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1153
    monitor-exit p0

    return-void

    .line 1152
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSFile(Ljava/lang/String;)V
    .locals 1
    .param p1, "file"    # Ljava/lang/String;

    .prologue
    .line 1101
    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psFile:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1102
    monitor-exit p0

    return-void

    .line 1101
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSImageableArea(IIII)V
    .locals 1
    .param p1, "llx"    # I
    .param p2, "lly"    # I
    .param p3, "urx"    # I
    .param p4, "ury"    # I

    .prologue
    .line 1141
    monitor-enter p0

    :try_start_0
    iput p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I

    .line 1142
    iput p2, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I

    .line 1143
    iput p3, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I

    .line 1144
    iput p4, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1145
    monitor-exit p0

    return-void

    .line 1141
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSLevel(I)V
    .locals 1
    .param p1, "level"    # I

    .prologue
    .line 1168
    monitor-enter p0

    :try_start_0
    iput p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psLevel:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1169
    monitor-exit p0

    return-void

    .line 1168
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSOPI(Z)V
    .locals 1
    .param p1, "opi"    # Z

    .prologue
    .line 1192
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psOPI:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1193
    monitor-exit p0

    return-void

    .line 1192
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSPaperHeight(I)V
    .locals 1
    .param p1, "height"    # I

    .prologue
    .line 1135
    monitor-enter p0

    :try_start_0
    iput p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    .line 1136
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I

    .line 1137
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1138
    monitor-exit p0

    return-void

    .line 1135
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSPaperSize(Ljava/lang/String;)Z
    .locals 2
    .param p1, "size"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 1105
    monitor-enter p0

    :try_start_0
    const-string v1, "match"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1106
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 1122
    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLY:I

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I

    .line 1123
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I

    .line 1124
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1125
    const/4 v0, 0x1

    :cond_0
    monitor-exit p0

    return v0

    .line 1107
    :cond_1
    :try_start_1
    const-string v1, "letter"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1108
    const/16 v0, 0x264

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 1109
    const/16 v0, 0x318

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1105
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 1110
    :cond_2
    :try_start_2
    const-string v1, "legal"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1111
    const/16 v0, 0x264

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 1112
    const/16 v0, 0x3f0

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    goto :goto_0

    .line 1113
    :cond_3
    const-string v1, "A4"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1114
    const/16 v0, 0x253

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 1115
    const/16 v0, 0x34a

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I

    goto :goto_0

    .line 1116
    :cond_4
    const-string v1, "A3"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1117
    const/16 v0, 0x34a

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 1118
    const/16 v0, 0x4a6

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperHeight:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method declared-synchronized setPSPaperWidth(I)V
    .locals 1
    .param p1, "width"    # I

    .prologue
    .line 1129
    monitor-enter p0

    :try_start_0
    iput p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    .line 1130
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableLLX:I

    .line 1131
    iget v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPaperWidth:I

    iput v0, p0, Lcom/cerience/reader/pdf/GlobalParams;->psImageableURX:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1132
    monitor-exit p0

    return-void

    .line 1129
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSPreload(Z)V
    .locals 1
    .param p1, "preload"    # Z

    .prologue
    .line 1188
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psPreload:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1189
    monitor-exit p0

    return-void

    .line 1188
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPSShrinkLarger(Z)V
    .locals 1
    .param p1, "shrink"    # Z

    .prologue
    .line 1156
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->psShrinkLarger:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1157
    monitor-exit p0

    return-void

    .line 1156
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setPrintCommands(Z)V
    .locals 1
    .param p1, "printCommandsA"    # Z

    .prologue
    .line 1233
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->printCommands:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1234
    monitor-exit p0

    return-void

    .line 1233
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setTextEOL(Ljava/lang/String;)Z
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 1204
    monitor-enter p0

    :try_start_0
    const-string v1, "unix"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1205
    const/4 v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1213
    :goto_0
    monitor-exit p0

    return v0

    .line 1206
    :cond_0
    :try_start_1
    const-string v1, "dos"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1207
    const/4 v1, 0x2

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1204
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 1208
    :cond_1
    :try_start_2
    const-string v1, "mac"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1209
    const/4 v1, 0x3

    iput v1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEOL:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1211
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method declared-synchronized setTextEncoding(Ljava/lang/String;)V
    .locals 1
    .param p1, "encodingName"    # Ljava/lang/String;

    .prologue
    .line 1200
    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textEncoding:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1201
    monitor-exit p0

    return-void

    .line 1200
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setTextKeepTinyChars(Z)V
    .locals 1
    .param p1, "keep"    # Z

    .prologue
    .line 1221
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textKeepTinyChars:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1222
    monitor-exit p0

    return-void

    .line 1221
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setTextPageBreaks(Z)V
    .locals 1
    .param p1, "pageBreaks"    # Z

    .prologue
    .line 1217
    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GlobalParams;->textPageBreaks:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1218
    monitor-exit p0

    return-void

    .line 1217
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
