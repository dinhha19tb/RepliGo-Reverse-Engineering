.class public Lcom/cerience/reader/cpdf/PdfUtils;
.super Ljava/lang/Object;
.source "PdfUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    }
.end annotation


# static fields
.field public static final SCALE_DEV_TO_USER:F = 0.24f

.field public static final SCALE_USER_TO_DEV:F = 4.1666665f


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;
    .locals 6
    .param p0, "x1"    # F
    .param p1, "y1"    # F
    .param p2, "x2"    # F
    .param p3, "y2"    # F
    .param p4, "pad"    # F

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f000000    # 0.5f

    .line 82
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 83
    .local v0, "bbox":Lcom/cerience/reader/render/XYRect;
    cmpg-float v1, p0, p2

    if-gez v1, :cond_0

    .line 84
    sub-float v1, p0, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 85
    sub-float v1, p2, p0

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 90
    :goto_0
    cmpg-float v1, p1, p3

    if-gez v1, :cond_1

    .line 91
    sub-float v1, p1, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 92
    sub-float v1, p3, p1

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 97
    :goto_1
    return-object v0

    .line 87
    :cond_0
    sub-float v1, p2, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 88
    sub-float v1, p0, p2

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_0

    .line 94
    :cond_1
    sub-float v1, p3, p4

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 95
    sub-float v1, p1, p3

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    mul-float v2, v5, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_1
.end method

.method public static decodeText(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "text"    # Ljava/lang/String;

    .prologue
    .line 243
    move-object v1, p0

    .line 244
    .local v1, "s":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 245
    const-string v3, "\u00fe\u00ff"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 247
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 248
    .local v2, "sb":Ljava/lang/StringBuffer;
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v0, v3, :cond_2

    .line 251
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 253
    .end local v0    # "i":I
    .end local v2    # "sb":Ljava/lang/StringBuffer;
    :cond_0
    const-string v3, "\r\n"

    const-string v4, "\n"

    invoke-static {v1, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 254
    const-string v3, "\r"

    const-string v4, "\n"

    invoke-static {v1, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 256
    :cond_1
    return-object v1

    .line 249
    .restart local v0    # "i":I
    .restart local v2    # "sb":Ljava/lang/StringBuffer;
    :cond_2
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    int-to-char v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 248
    add-int/lit8 v0, v0, 0x2

    goto :goto_0
.end method

.method public static deflate([B)[B
    .locals 5
    .param p0, "stream"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 225
    new-instance v3, Ljava/util/zip/Deflater;

    invoke-direct {v3}, Ljava/util/zip/Deflater;-><init>()V

    .line 226
    .local v3, "deflater":Ljava/util/zip/Deflater;
    invoke-virtual {v3, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 227
    invoke-virtual {v3}, Ljava/util/zip/Deflater;->finish()V

    .line 229
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v4, p0

    invoke-direct {v0, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 230
    .local v0, "bos":Ljava/io/ByteArrayOutputStream;
    const/16 v4, 0x400

    new-array v1, v4, [B

    .line 231
    .local v1, "buffer":[B
    :goto_0
    invoke-virtual {v3}, Ljava/util/zip/Deflater;->finished()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 237
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 239
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    return-object v4

    .line 232
    :cond_0
    invoke-virtual {v3, v1}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    .line 233
    .local v2, "bytesCompressed":I
    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0
.end method

.method public static encodeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "text"    # Ljava/lang/String;

    .prologue
    const/16 v6, 0x23

    .line 351
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 353
    .local v3, "sb":Ljava/lang/StringBuffer;
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    .line 354
    .local v4, "src":[C
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v5, v4

    if-lt v2, v5, :cond_0

    .line 365
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    .line 368
    .end local v2    # "i":I
    .end local v4    # "src":[C
    .end local p0    # "text":Ljava/lang/String;
    :goto_1
    return-object p0

    .line 355
    .restart local v2    # "i":I
    .restart local v4    # "src":[C
    .restart local p0    # "text":Ljava/lang/String;
    :cond_0
    aget-char v0, v4, v2

    .line 356
    .local v0, "ch":I
    if-eq v0, v6, :cond_1

    const/16 v5, 0x2f

    if-eq v0, v5, :cond_1

    const/16 v5, 0x9

    if-eq v0, v5, :cond_1

    const/16 v5, 0x20

    if-eq v0, v5, :cond_1

    .line 357
    const/16 v5, 0xd

    if-eq v0, v5, :cond_1

    const/16 v5, 0xa

    if-eq v0, v5, :cond_1

    const/16 v5, 0x21

    if-ge v0, v5, :cond_2

    const/16 v5, 0x7e

    if-le v0, v5, :cond_2

    .line 359
    :cond_1
    const/16 v5, 0x23

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 360
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 354
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 362
    :cond_2
    int-to-char v5, v0

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 366
    .end local v0    # "ch":I
    .end local v2    # "i":I
    .end local v4    # "src":[C
    :catch_0
    move-exception v1

    .line 368
    .local v1, "e":Ljava/lang/Exception;
    goto :goto_1
.end method

.method public static encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;
    .locals 11
    .param p0, "text"    # Ljava/lang/String;
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "includeBOM"    # Z

    .prologue
    .line 276
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 278
    .local v5, "sb":Ljava/lang/StringBuffer;
    if-nez p1, :cond_2

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    .line 279
    .local v6, "src":[C
    :goto_0
    const/4 v3, 0x0

    .line 280
    .local v3, "hexFormat":Z
    if-eqz p1, :cond_3

    iget-object v8, p1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    if-eqz v8, :cond_3

    iget-object v8, p1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 283
    const/4 v3, 0x1

    .line 294
    :cond_0
    :goto_1
    if-eqz v3, :cond_b

    .line 295
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    .line 297
    const/16 v8, 0x3c

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 298
    if-eqz p2, :cond_1

    .line 299
    const-string v8, "FEFF"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 300
    :cond_1
    array-length v10, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_2
    if-lt v9, v10, :cond_5

    .line 316
    const/16 v8, 0x3e

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 341
    :goto_3
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    .line 346
    .end local v3    # "hexFormat":Z
    .end local v6    # "src":[C
    :goto_4
    return-object v8

    .line 278
    :cond_2
    const/4 v8, 0x0

    invoke-static {p0, p1, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->unicodeToCharCode(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)[C

    move-result-object v6

    goto :goto_0

    .line 286
    .restart local v3    # "hexFormat":Z
    .restart local v6    # "src":[C
    :cond_3
    array-length v9, v6

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v9, :cond_0

    aget-char v1, v6, v8

    .line 287
    .local v1, "ch":I
    const v10, 0xff00

    and-int/2addr v10, v1

    if-eqz v10, :cond_4

    .line 288
    const/4 v3, 0x1

    .line 289
    goto :goto_1

    .line 286
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 300
    .end local v1    # "ch":I
    :cond_5
    aget-char v1, v6, v9

    .line 301
    .restart local v1    # "ch":I
    const/16 v8, 0xa

    if-eq v1, v8, :cond_6

    .line 302
    shr-int/lit8 v8, v1, 0xc

    and-int/lit8 v0, v8, 0xf

    .line 303
    .local v0, "c":I
    const/16 v8, 0x9

    if-gt v0, v8, :cond_7

    const/16 v8, 0x30

    :goto_6
    add-int/2addr v0, v8

    .line 304
    int-to-char v8, v0

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 305
    shr-int/lit8 v8, v1, 0x8

    and-int/lit8 v0, v8, 0xf

    .line 306
    const/16 v8, 0x9

    if-gt v0, v8, :cond_8

    const/16 v8, 0x30

    :goto_7
    add-int/2addr v0, v8

    .line 307
    int-to-char v8, v0

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 308
    shr-int/lit8 v8, v1, 0x4

    and-int/lit8 v0, v8, 0xf

    .line 309
    const/16 v8, 0x9

    if-gt v0, v8, :cond_9

    const/16 v8, 0x30

    :goto_8
    add-int/2addr v0, v8

    .line 310
    int-to-char v8, v0

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 311
    and-int/lit8 v0, v1, 0xf

    .line 312
    const/16 v8, 0x9

    if-gt v0, v8, :cond_a

    const/16 v8, 0x30

    :goto_9
    add-int/2addr v0, v8

    .line 313
    int-to-char v8, v0

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 300
    .end local v0    # "c":I
    :cond_6
    add-int/lit8 v8, v9, 0x1

    move v9, v8

    goto :goto_2

    .line 303
    .restart local v0    # "c":I
    :cond_7
    const/16 v8, 0x37

    goto :goto_6

    .line 306
    :cond_8
    const/16 v8, 0x37

    goto :goto_7

    .line 309
    :cond_9
    const/16 v8, 0x37

    goto :goto_8

    .line 312
    :cond_a
    const/16 v8, 0x37

    goto :goto_9

    .line 318
    .end local v0    # "c":I
    .end local v1    # "ch":I
    :cond_b
    const/16 v8, 0x28

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 319
    array-length v9, v6

    const/4 v8, 0x0

    :goto_a
    if-lt v8, v9, :cond_c

    .line 339
    const/16 v8, 0x29

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 342
    .end local v3    # "hexFormat":Z
    .end local v6    # "src":[C
    :catch_0
    move-exception v2

    .line 344
    .local v2, "e":Ljava/lang/Exception;
    const-string v8, "("

    const-string v9, "\\050"

    invoke-static {p0, v8, v9}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 345
    .local v4, "out":Ljava/lang/String;
    const-string v8, ")"

    const-string v9, "\\051"

    invoke-static {v4, v8, v9}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 346
    const-string v8, "\n"

    const-string v9, "\\r"

    invoke-static {v4, v8, v9}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_4

    .line 319
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v4    # "out":Ljava/lang/String;
    .restart local v3    # "hexFormat":Z
    .restart local v6    # "src":[C
    :cond_c
    :try_start_1
    aget-char v1, v6, v8

    .line 320
    .restart local v1    # "ch":I
    and-int/lit16 v7, v1, 0xff

    .line 321
    .local v7, "value":I
    const/16 v10, 0x7f

    if-gt v7, v10, :cond_d

    const/16 v10, 0x28

    if-eq v7, v10, :cond_d

    const/16 v10, 0x29

    if-eq v7, v10, :cond_d

    const/16 v10, 0x5c

    if-ne v7, v10, :cond_e

    .line 323
    :cond_d
    const/16 v10, 0x5c

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 324
    shr-int/lit8 v10, v7, 0x6

    and-int/lit8 v10, v10, 0x7

    add-int/lit8 v10, v10, 0x30

    int-to-char v10, v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 325
    shr-int/lit8 v10, v7, 0x3

    and-int/lit8 v10, v10, 0x7

    add-int/lit8 v10, v10, 0x30

    int-to-char v10, v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 326
    and-int/lit8 v10, v7, 0x7

    add-int/lit8 v10, v10, 0x30

    int-to-char v10, v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 319
    :goto_b
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 327
    :cond_e
    const/16 v10, 0xa

    if-ne v7, v10, :cond_10

    .line 332
    if-nez p1, :cond_f

    .line 333
    const-string v10, "\\r"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_b

    .line 334
    :cond_f
    const/16 v10, 0x20

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_b

    .line 336
    :cond_10
    int-to-char v10, v7

    invoke-virtual {v5, v10}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_b
.end method

.method static fltToFloatStr(FI)Ljava/lang/String;
    .locals 11
    .param p0, "value"    # F
    .param p1, "maxDecimalDigits"    # I

    .prologue
    .line 56
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v7

    .line 57
    .local v7, "s":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    .line 58
    .local v6, "len":I
    const/16 v10, 0x2e

    invoke-virtual {v7, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 59
    .local v1, "decimalIndex":I
    add-int/lit8 v3, v1, 0x1

    .line 60
    .local v3, "firstDigit":I
    add-int v10, v3, p1

    invoke-static {v6, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 61
    .local v8, "stopIndex":I
    const/4 v9, 0x0

    .line 62
    .local v9, "zeroCount":I
    move v4, v3

    .local v4, "i":I
    move v5, v4

    .line 63
    .end local v4    # "i":I
    .local v5, "i":I
    :goto_0
    if-lt v5, v8, :cond_2

    move v4, v5

    .line 73
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :cond_0
    sub-int v2, v4, v9

    .line 76
    .local v2, "endIndex":I
    if-ne v2, v3, :cond_1

    .line 77
    add-int/lit8 v2, v2, 0x1

    .line 78
    :cond_1
    const/4 v10, 0x0

    invoke-virtual {v7, v10, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    return-object v10

    .line 64
    .end local v2    # "endIndex":I
    .end local v4    # "i":I
    .restart local v5    # "i":I
    :cond_2
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    invoke-virtual {v7, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 65
    .local v0, "c":C
    const/16 v10, 0x30

    if-eq v0, v10, :cond_3

    .line 66
    const/4 v9, 0x0

    move v5, v4

    .line 67
    .end local v4    # "i":I
    .restart local v5    # "i":I
    goto :goto_0

    .line 68
    .end local v5    # "i":I
    .restart local v4    # "i":I
    :cond_3
    add-int/lit8 v9, v9, 0x1

    .line 69
    const/4 v10, 0x2

    if-eq v9, v10, :cond_0

    move v5, v4

    .end local v4    # "i":I
    .restart local v5    # "i":I
    goto :goto_0
.end method

.method static fltToNumberStr(FI)Ljava/lang/String;
    .locals 3
    .param p0, "value"    # F
    .param p1, "maxDecimalDigits"    # I

    .prologue
    .line 48
    invoke-static {p0, p1}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v0

    .line 49
    .local v0, "s":Ljava/lang/String;
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 50
    const/4 v1, 0x0

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 51
    .end local v0    # "s":Ljava/lang/String;
    :cond_0
    return-object v0
.end method

.method static formatColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;
    .locals 2
    .param p0, "color"    # Lcom/cerience/reader/cpdf/PdfColor;
    .param p1, "strokingOp"    # Z

    .prologue
    .line 120
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 121
    .local v0, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfColor;->isGrayscale()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 122
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfColor;->toGrayString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 123
    if-eqz p1, :cond_0

    .line 124
    const-string v1, " G"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 132
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 125
    :cond_0
    const-string v1, " g"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 127
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 128
    if-eqz p1, :cond_2

    .line 129
    const-string v1, " RG"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 130
    :cond_2
    const-string v1, " rg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method

.method public static getFieldValues(Lcom/cerience/reader/cpdf/PdfField;)[Ljava/lang/String;
    .locals 15
    .param p0, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    const/4 v10, 0x0

    .line 182
    const/4 v8, 0x0

    .line 183
    .local v8, "values":[Ljava/lang/String;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 184
    .local v0, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v0, :cond_a

    .line 185
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isArray()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 186
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getArray()[Ljava/lang/String;

    move-result-object v8

    .line 198
    :cond_0
    :goto_0
    if-eqz v8, :cond_a

    .line 200
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getOptArray()[Ljava/lang/Object;

    move-result-object v5

    .line 201
    .local v5, "options":[Ljava/lang/Object;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField;->getOptExport()[Ljava/lang/String;

    move-result-object v4

    .line 202
    .local v4, "optExports":[Ljava/lang/Object;
    if-eqz v5, :cond_1

    if-eqz v4, :cond_1

    aget-object v9, v4, v10

    if-nez v9, :cond_5

    :cond_1
    move-object v9, v8

    .line 219
    .end local v4    # "optExports":[Ljava/lang/Object;
    .end local v5    # "options":[Ljava/lang/Object;
    :goto_1
    return-object v9

    .line 188
    :cond_2
    const/4 v7, 0x0

    .line 189
    .local v7, "value":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 190
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v9

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getName()Ljava/lang/String;

    move-result-object v7

    .line 193
    :cond_3
    :goto_2
    if-eqz v7, :cond_0

    .line 194
    const/4 v9, 0x1

    new-array v8, v9, [Ljava/lang/String;

    .line 195
    aput-object v7, v8, v10

    goto :goto_0

    .line 191
    :cond_4
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 192
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    .line 205
    .end local v7    # "value":Ljava/lang/String;
    .restart local v4    # "optExports":[Ljava/lang/Object;
    .restart local v5    # "options":[Ljava/lang/Object;
    :cond_5
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 206
    .local v2, "mappedValues":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    array-length v12, v8

    move v11, v10

    :goto_3
    if-lt v11, v12, :cond_6

    .line 216
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    goto :goto_1

    .line 206
    :cond_6
    aget-object v6, v8, v11

    .line 207
    .local v6, "s":Ljava/lang/String;
    const/4 v1, 0x0

    .line 208
    .local v1, "index":I
    array-length v13, v4

    move v9, v10

    :goto_4
    if-lt v9, v13, :cond_9

    .line 212
    :cond_7
    array-length v9, v4

    if-ge v1, v9, :cond_8

    .line 213
    aget-object v9, v5, v1

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 206
    :cond_8
    add-int/lit8 v9, v11, 0x1

    move v11, v9

    goto :goto_3

    .line 208
    :cond_9
    aget-object v3, v4, v9

    .line 209
    .local v3, "obj":Ljava/lang/Object;
    check-cast v3, Ljava/lang/String;

    .end local v3    # "obj":Ljava/lang/Object;
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_7

    .line 210
    add-int/lit8 v1, v1, 0x1

    .line 208
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 219
    .end local v1    # "index":I
    .end local v2    # "mappedValues":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/String;>;"
    .end local v4    # "optExports":[Ljava/lang/Object;
    .end local v5    # "options":[Ljava/lang/Object;
    .end local v6    # "s":Ljava/lang/String;
    :cond_a
    const/4 v9, 0x0

    goto :goto_1
.end method

.method static intToFloatStr(III)Ljava/lang/String;
    .locals 2
    .param p0, "value"    # I
    .param p1, "maxDecDigits"    # I
    .param p2, "scale"    # I

    .prologue
    .line 42
    if-ne p0, p2, :cond_0

    .line 43
    const-string v0, "1.0"

    .line 44
    :goto_0
    return-object v0

    :cond_0
    int-to-float v0, p0

    int-to-float v1, p2

    div-float/2addr v0, v1

    invoke-static {v0, p1}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method static intToNumberStr(III)Ljava/lang/String;
    .locals 3
    .param p0, "value"    # I
    .param p1, "maxDecDigits"    # I
    .param p2, "scale"    # I

    .prologue
    .line 34
    invoke-static {p0, p1, p2}, Lcom/cerience/reader/cpdf/PdfUtils;->intToFloatStr(III)Ljava/lang/String;

    move-result-object v0

    .line 35
    .local v0, "s":Ljava/lang/String;
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 36
    const/4 v1, 0x0

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 37
    .end local v0    # "s":Ljava/lang/String;
    :cond_0
    return-object v0
.end method

.method public static longToPdfDate(J)Ljava/lang/String;
    .locals 12
    .param p0, "date"    # J

    .prologue
    .line 156
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    .line 158
    .local v9, "sb":Ljava/lang/StringBuffer;
    :try_start_0
    new-instance v11, Ljava/util/Date;

    invoke-direct {v11, p0, p1}, Ljava/util/Date;-><init>(J)V

    .line 159
    .local v11, "sysDate":Ljava/util/Date;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    .line 160
    .local v7, "cal":Ljava/util/Calendar;
    invoke-virtual {v7, v11}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 161
    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v0, "\'D:\'yyyyMMddHHmmss"

    invoke-direct {v10, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 162
    .local v10, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 163
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {v7, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    .line 164
    const/4 v4, 0x5

    invoke-virtual {v7, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x7

    invoke-virtual {v7, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/16 v6, 0xe

    invoke-virtual {v7, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    .line 163
    invoke-virtual/range {v0 .. v6}, Ljava/util/TimeZone;->getOffset(IIIIII)I

    move-result v8

    .line 165
    .local v8, "offset":I
    const v0, 0x36ee80

    div-int/2addr v8, v0

    .line 166
    if-nez v8, :cond_1

    .line 167
    const/16 v0, 0x5a

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 171
    :goto_0
    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    .line 172
    const/16 v0, 0xa

    if-ge v8, v0, :cond_0

    .line 173
    const/16 v0, 0x30

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 174
    :cond_0
    invoke-virtual {v9, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 175
    const-string v0, "\'00\'"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    .end local v7    # "cal":Ljava/util/Calendar;
    .end local v8    # "offset":I
    .end local v10    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v11    # "sysDate":Ljava/util/Date;
    :goto_1
    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 168
    .restart local v7    # "cal":Ljava/util/Calendar;
    .restart local v8    # "offset":I
    .restart local v10    # "sdf":Ljava/text/SimpleDateFormat;
    .restart local v11    # "sysDate":Ljava/util/Date;
    :cond_1
    if-lez v8, :cond_2

    .line 169
    const/16 v0, 0x2b

    :try_start_1
    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 176
    .end local v7    # "cal":Ljava/util/Calendar;
    .end local v8    # "offset":I
    .end local v10    # "sdf":Ljava/text/SimpleDateFormat;
    .end local v11    # "sysDate":Ljava/util/Date;
    :catch_0
    move-exception v0

    goto :goto_1

    .line 170
    .restart local v7    # "cal":Ljava/util/Calendar;
    .restart local v8    # "offset":I
    .restart local v10    # "sdf":Ljava/text/SimpleDateFormat;
    .restart local v11    # "sysDate":Ljava/util/Date;
    :cond_2
    const/16 v0, 0x2d

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method static renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;
    .locals 2
    .param p0, "color"    # Lcom/cerience/reader/cpdf/PdfColor;
    .param p1, "strokingOp"    # Z

    .prologue
    .line 136
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 137
    .local v0, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfColor;->isGrayscale()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 138
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfColor;->toGrayString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 139
    if-eqz p1, :cond_0

    .line 140
    const-string v1, " G"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 148
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 141
    :cond_0
    const-string v1, " g"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 143
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 144
    if-eqz p1, :cond_2

    .line 145
    const-string v1, " RG"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 146
    :cond_2
    const-string v1, " rg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method

.method public static unicodeToCharCode(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)[C
    .locals 7
    .param p0, "text"    # Ljava/lang/String;
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "zeroForNonmapped"    # Z

    .prologue
    .line 373
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    .line 374
    .local v4, "mappedChars":[C
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 375
    .local v3, "length":I
    iget-object v5, p1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxFont;->getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v1

    .line 376
    .local v1, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v3, :cond_0

    .line 387
    return-object v4

    .line 377
    :cond_0
    aget-char v5, v4, v2

    const/16 v6, 0xff

    if-le v5, v6, :cond_2

    .line 378
    aget-char v5, v4, v2

    invoke-virtual {v1, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToCharCode(I)I

    move-result v0

    .line 379
    .local v0, "ch":I
    if-nez v0, :cond_1

    if-eqz p2, :cond_3

    .line 380
    :cond_1
    int-to-char v5, v0

    aput-char v5, v4, v2

    .line 376
    .end local v0    # "ch":I
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 383
    .restart local v0    # "ch":I
    :cond_3
    const/16 v5, 0xa4

    aput-char v5, v4, v2

    goto :goto_1
.end method

.method public static writeEncodedText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/XRef;IILjava/io/DataOutputStream;)V
    .locals 6
    .param p0, "text"    # Ljava/lang/String;
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p3, "objNum"    # I
    .param p4, "objGen"    # I
    .param p5, "dos"    # Ljava/io/DataOutputStream;

    .prologue
    .line 260
    const/4 v4, 0x0

    invoke-static {p0, p1, v4}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v1

    .line 261
    .local v1, "encoded":Ljava/lang/String;
    const/4 v4, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 263
    .local v2, "encodedText":Ljava/lang/String;
    :try_start_0
    invoke-virtual {p2, v2, p3, p4}, Lcom/cerience/reader/pdf/XRef;->encodeText(Ljava/lang/String;II)[B

    move-result-object v0

    .line 264
    .local v0, "cryptData":[B
    const-string v4, "("

    invoke-virtual {p5, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 265
    invoke-virtual {p5, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 266
    const-string v4, ")"

    invoke-virtual {p5, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 273
    .end local v0    # "cryptData":[B
    :goto_0
    return-void

    .line 267
    :catch_0
    move-exception v3

    .line 270
    .local v3, "ioex":Ljava/io/IOException;
    :try_start_1
    invoke-virtual {p5, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 271
    :catch_1
    move-exception v4

    goto :goto_0
.end method
