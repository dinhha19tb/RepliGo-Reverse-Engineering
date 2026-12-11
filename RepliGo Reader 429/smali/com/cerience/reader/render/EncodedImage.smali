.class public Lcom/cerience/reader/render/EncodedImage;
.super Ljava/lang/Object;
.source "EncodedImage.java"


# instance fields
.field bitmap:Landroid/graphics/Bitmap;

.field bitmapHeight:I

.field bitmapWidth:I

.field cmpImage:[B

.field cmpImageHeight:I

.field cmpImageWidth:I

.field private colorMode:Lcom/cerience/reader/render/ColorMode;

.field minInSampleSize:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V
    .locals 2
    .param p1, "bitmapA"    # Landroid/graphics/Bitmap;
    .param p2, "cmpFormatA"    # Landroid/graphics/Bitmap$CompressFormat;
    .param p3, "cmpQuality"    # I
    .param p4, "widthA"    # I
    .param p5, "heightA"    # I
    .param p6, "minScaleFactorA"    # I
    .param p7, "maxScaleFactorA"    # I
    .param p8, "bRecyclableBitmap"    # Z

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/render/EncodedImage;->minInSampleSize:I

    .line 28
    new-instance v1, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v1}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/render/EncodedImage;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 34
    if-eqz p1, :cond_1

    .line 35
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 37
    .local v0, "os":Ljava/io/ByteArrayOutputStream;
    invoke-virtual {p1, p2, p3, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 38
    if-eqz p8, :cond_0

    .line 40
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 43
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    .line 44
    iput p4, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageWidth:I

    .line 45
    iput p5, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageHeight:I

    .line 48
    invoke-virtual {p0, p6, p7}, Lcom/cerience/reader/render/EncodedImage;->makePurgeableBitmap(II)V

    .line 51
    .end local v0    # "os":Ljava/io/ByteArrayOutputStream;
    :cond_1
    return-void
.end method

.method public constructor <init>([BIIIIZ)V
    .locals 8
    .param p1, "cmpImageA"    # [B
    .param p2, "widthA"    # I
    .param p3, "heightA"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "bCompressedA"    # Z

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput v2, p0, Lcom/cerience/reader/render/EncodedImage;->minInSampleSize:I

    .line 28
    new-instance v0, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v0}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 55
    if-nez p6, :cond_1

    .line 56
    array-length v3, p1

    move-object v0, p0

    move-object v1, p1

    move v5, v4

    move v6, v2

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/render/EncodedImage;->makeBitmap([BIIIIZ)V

    .line 57
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 59
    .local v7, "os":Ljava/io/ByteArrayOutputStream;
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v7}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    .line 61
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageWidth:I

    .line 62
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageHeight:I

    .line 63
    iget-object v1, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    monitor-enter v1

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    .line 63
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    .end local v7    # "os":Ljava/io/ByteArrayOutputStream;
    :cond_0
    :goto_0
    invoke-virtual {p0, p4, p5}, Lcom/cerience/reader/render/EncodedImage;->makePurgeableBitmap(II)V

    .line 74
    return-void

    .line 63
    .restart local v7    # "os":Ljava/io/ByteArrayOutputStream;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 69
    .end local v7    # "os":Ljava/io/ByteArrayOutputStream;
    :cond_1
    iput-object p1, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    .line 70
    iput p2, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageWidth:I

    .line 71
    iput p3, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageHeight:I

    goto :goto_0
.end method


# virtual methods
.method public adjustBitmapSize(I)V
    .locals 0
    .param p1, "newScaleA"    # I

    .prologue
    .line 121
    invoke-virtual {p0, p1, p1}, Lcom/cerience/reader/render/EncodedImage;->makePurgeableBitmap(II)V

    .line 122
    return-void
.end method

.method public clearBitmap()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 81
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 82
    iget-object v1, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    monitor-enter v1

    .line 83
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 84
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    .line 82
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    :cond_0
    iput-object v2, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    .line 88
    return-void

    .line 82
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getBitmapHeight()I
    .locals 1

    .prologue
    .line 96
    iget v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmapHeight:I

    return v0
.end method

.method public getBitmapWidth()I
    .locals 1

    .prologue
    .line 92
    iget v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmapWidth:I

    return v0
.end method

.method public getCmpImageHeight()I
    .locals 1

    .prologue
    .line 104
    iget v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageHeight:I

    return v0
.end method

.method public getCmpImageWidth()I
    .locals 1

    .prologue
    .line 100
    iget v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImageWidth:I

    return v0
.end method

.method public getColorMode()Lcom/cerience/reader/render/ColorMode;
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->colorMode:Lcom/cerience/reader/render/ColorMode;

    return-object v0
.end method

.method public getSize()I
    .locals 1

    .prologue
    .line 108
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    array-length v0, v0

    goto :goto_0
.end method

.method public makeBitmap([BIIIIZ)V
    .locals 9
    .param p1, "dataA"    # [B
    .param p2, "offsetA"    # I
    .param p3, "lengthA"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "bPurgeableA"    # Z

    .prologue
    const/4 v7, 0x1

    .line 141
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 142
    .local v6, "opts":Landroid/graphics/BitmapFactory$Options;
    iput-boolean v7, v6, Landroid/graphics/BitmapFactory$Options;->inDither:Z

    .line 143
    sget-object v7, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v7, v6, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 144
    invoke-static {p4, p5}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 145
    const/16 v5, 0x19

    .line 146
    .local v5, "maxSampleSize":I
    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    if-lt v7, v5, :cond_0

    .line 147
    const/16 v7, 0x18

    iput v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 148
    :cond_0
    const/4 v7, 0x0

    iput-object v7, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    .line 149
    const/4 v0, 0x1

    .line 150
    .local v0, "bRetry":Z
    const v4, 0x2625a0

    .line 151
    .local v4, "maxImageSize":I
    :goto_0
    if-eqz v0, :cond_1

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    if-lt v7, v5, :cond_2

    .line 186
    :cond_1
    return-void

    .line 155
    :cond_2
    const/4 v0, 0x0

    .line 157
    const/4 v7, 0x1

    :try_start_0
    iput-boolean v7, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 158
    const/4 v1, 0x0

    .line 159
    .local v1, "done":Z
    :goto_1
    if-eqz v1, :cond_4

    .line 169
    if-eqz p6, :cond_3

    .line 171
    const/4 v7, 0x1

    iput-boolean v7, v6, Landroid/graphics/BitmapFactory$Options;->inInputShareable:Z

    .line 172
    const/4 v7, 0x1

    iput-boolean v7, v6, Landroid/graphics/BitmapFactory$Options;->inPurgeable:Z

    .line 174
    :cond_3
    const/4 v7, 0x0

    iput-boolean v7, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 175
    invoke-static {p1, p2, p3, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    .line 176
    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput v7, p0, Lcom/cerience/reader/render/EncodedImage;->bitmapWidth:I

    .line 177
    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput v7, p0, Lcom/cerience/reader/render/EncodedImage;->bitmapHeight:I

    goto :goto_0

    .line 179
    .end local v1    # "done":Z
    :catch_0
    move-exception v7

    goto :goto_0

    .line 160
    .restart local v1    # "done":Z
    :cond_4
    invoke-static {p1, p2, p3, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 161
    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    mul-int v3, v7, v8

    .line 162
    .local v3, "imageSize":I
    if-le v3, v4, :cond_5

    .line 163
    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 164
    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    iput v7, p0, Lcom/cerience/reader/render/EncodedImage;->minInSampleSize:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    .line 181
    .end local v1    # "done":Z
    .end local v3    # "imageSize":I
    :catch_1
    move-exception v2

    .line 182
    .local v2, "e":Ljava/lang/OutOfMemoryError;
    const/4 v0, 0x1

    .line 183
    div-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 166
    .end local v2    # "e":Ljava/lang/OutOfMemoryError;
    .restart local v1    # "done":Z
    .restart local v3    # "imageSize":I
    :cond_5
    const/4 v1, 0x1

    goto :goto_1
.end method

.method makePurgeableBitmap(II)V
    .locals 8
    .param p1, "minScaleFactorA"    # I
    .param p2, "maxScaleFactorA"    # I

    .prologue
    .line 125
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    if-eqz v0, :cond_1

    .line 126
    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/EncodedImage;->minInSampleSize:I

    if-le p2, v0, :cond_1

    .line 127
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/render/EncodedImage;->bitmap:Landroid/graphics/Bitmap;

    .line 128
    .local v7, "oldBitmap":Landroid/graphics/Bitmap;
    iget-object v1, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/cerience/reader/render/EncodedImage;->cmpImage:[B

    array-length v3, v0

    const/4 v6, 0x1

    move-object v0, p0

    move v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/render/EncodedImage;->makeBitmap([BIIIIZ)V

    .line 129
    if-eqz v7, :cond_1

    .line 130
    monitor-enter v7

    .line 131
    :try_start_0
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 130
    monitor-exit v7

    .line 136
    .end local v7    # "oldBitmap":Landroid/graphics/Bitmap;
    :cond_1
    return-void

    .line 130
    .restart local v7    # "oldBitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setColorMode(Lcom/cerience/reader/render/ColorMode;)V
    .locals 0
    .param p1, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;

    .prologue
    .line 116
    iput-object p1, p0, Lcom/cerience/reader/render/EncodedImage;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 117
    return-void
.end method
