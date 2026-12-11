.class public Lcom/cerience/reader/pdf/CpdfCommon;
.super Ljava/lang/Object;
.source "CpdfCommon.java"


# instance fields
.field protected doc:Lcom/cerience/reader/pdf/PDFDoc;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "configFileName"    # Ljava/lang/String;

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-static {p1}, Lcom/cerience/reader/pdf/GlobalParams;->init(Ljava/lang/String;)V

    .line 28
    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables;->init()V

    .line 29
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 134
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 136
    :cond_0
    return-void
.end method

.method public getNumPages()I
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 143
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v0

    return v0
.end method

.method getPageBox(ILjava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1
    .param p1, "page"    # I
    .param p2, "box"    # Ljava/lang/String;

    .prologue
    .line 149
    const-string v0, "media"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .line 164
    :goto_0
    return-object v0

    .line 152
    :cond_0
    const-string v0, "crop"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 153
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    goto :goto_0

    .line 155
    :cond_1
    const-string v0, "bleed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 156
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getBleedBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    goto :goto_0

    .line 158
    :cond_2
    const-string v0, "trim"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 159
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getTrimBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    goto :goto_0

    .line 161
    :cond_3
    const-string v0, "art"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 162
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getCatalog()Lcom/cerience/reader/pdf/Catalog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getArtBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    goto :goto_0

    .line 164
    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getPageBoxXMax(ILjava/lang/String;)I
    .locals 2
    .param p1, "page"    # I
    .param p2, "box"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 227
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 228
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 230
    :cond_0
    const/4 v1, 0x1

    if-lt p1, v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v1

    if-le p1, v1, :cond_2

    .line 231
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v1

    .line 233
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/CpdfCommon;->getPageBox(ILjava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .local v0, "b":Lcom/cerience/reader/pdf/PDFRectangle;
    if-nez v0, :cond_3

    .line 234
    const/4 v1, 0x0

    .line 236
    :goto_0
    return v1

    :cond_3
    iget v1, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    goto :goto_0
.end method

.method public getPageBoxXMin(ILjava/lang/String;)I
    .locals 2
    .param p1, "page"    # I
    .param p2, "box"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 179
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 180
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 182
    :cond_0
    const/4 v1, 0x1

    if-lt p1, v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v1

    if-le p1, v1, :cond_2

    .line 183
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v1

    .line 185
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/CpdfCommon;->getPageBox(ILjava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .local v0, "b":Lcom/cerience/reader/pdf/PDFRectangle;
    if-nez v0, :cond_3

    .line 186
    const/4 v1, 0x0

    .line 188
    :goto_0
    return v1

    :cond_3
    iget v1, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    goto :goto_0
.end method

.method public getPageBoxYMax(ILjava/lang/String;)I
    .locals 2
    .param p1, "page"    # I
    .param p2, "box"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 251
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 252
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 254
    :cond_0
    const/4 v1, 0x1

    if-lt p1, v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v1

    if-le p1, v1, :cond_2

    .line 255
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v1

    .line 257
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/CpdfCommon;->getPageBox(ILjava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .local v0, "b":Lcom/cerience/reader/pdf/PDFRectangle;
    if-nez v0, :cond_3

    .line 258
    const/4 v1, 0x0

    .line 260
    :goto_0
    return v1

    :cond_3
    iget v1, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto :goto_0
.end method

.method public getPageBoxYMin(ILjava/lang/String;)I
    .locals 2
    .param p1, "page"    # I
    .param p2, "box"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 203
    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v1, :cond_0

    .line 204
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 206
    :cond_0
    const/4 v1, 0x1

    if-lt p1, v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v1

    if-le p1, v1, :cond_2

    .line 207
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v1

    .line 209
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/CpdfCommon;->getPageBox(ILjava/lang/String;)Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    .local v0, "b":Lcom/cerience/reader/pdf/PDFRectangle;
    if-nez v0, :cond_3

    .line 210
    const/4 v1, 0x0

    .line 212
    :goto_0
    return v1

    :cond_3
    iget v1, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    goto :goto_0
.end method

.method public getPageHeight(I)I
    .locals 1
    .param p1, "page"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 294
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 295
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 297
    :cond_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v0

    if-le p1, v0, :cond_2

    .line 298
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v0

    .line 300
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFDoc;->getPageCropHeight(I)I

    move-result v0

    return v0
.end method

.method public getPageRotation(I)I
    .locals 1
    .param p1, "page"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 312
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 313
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 315
    :cond_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v0

    if-le p1, v0, :cond_2

    .line 316
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v0

    .line 318
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFDoc;->getPageRotate(I)I

    move-result v0

    return v0
.end method

.method public getPageWidth(I)I
    .locals 1
    .param p1, "page"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/BadPageNumException;
        }
    .end annotation

    .prologue
    .line 274
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 275
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 277
    :cond_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDoc;->getNumPages()I

    move-result v0

    if-le p1, v0, :cond_2

    .line 278
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/BadPageNumException;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/BadPageNumException;-><init>()V

    throw v0

    .line 280
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/PDFDoc;->getPageCropWidth(I)I

    move-result v0

    return v0
.end method

.method public loadFile(Ljava/lang/String;)V
    .locals 1
    .param p1, "pdfFileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    .line 56
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/CpdfCommon;->loadFileWithPassword(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    return-void
.end method

.method public loadFileWithPassword(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "pdfFileName"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 77
    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 78
    new-instance v0, Lcom/cerience/reader/pdf/PDFDoc;

    invoke-direct {v0, p1, p2, p2, v1}, Lcom/cerience/reader/pdf/PDFDoc;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 79
    return-void
.end method

.method public loadMem([BII)V
    .locals 1
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    .line 98
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/cerience/reader/pdf/CpdfCommon;->loadMemWithPassword([BIILjava/lang/String;)V

    .line 99
    return-void
.end method

.method public loadMemWithPassword([BIILjava/lang/String;)V
    .locals 3
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "password"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 122
    iput-object v2, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 123
    new-instance v0, Lcom/cerience/reader/pdf/MemStream;

    invoke-direct {v0, p1, p2, p3, v2}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 124
    .local v0, "stream":Lcom/cerience/reader/pdf/MemStream;
    new-instance v1, Lcom/cerience/reader/pdf/PDFDoc;

    invoke-direct {v1, v0, p4, p4, v2}, Lcom/cerience/reader/pdf/PDFDoc;-><init>(Lcom/cerience/reader/pdf/BaseStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 125
    return-void
.end method

.method public okToExtractText()Z
    .locals 2

    .prologue
    .line 330
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 331
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 333
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDoc;->okToCopy(Z)Z

    move-result v0

    return v0
.end method

.method public okToPrint()Z
    .locals 2

    .prologue
    .line 345
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    if-nez v0, :cond_0

    .line 346
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 348
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/CpdfCommon;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDoc;->okToPrint(Z)Z

    move-result v0

    return v0
.end method

.method pdfSetConfig(Ljava/lang/String;)V
    .locals 3
    .param p1, "command"    # Ljava/lang/String;

    .prologue
    .line 36
    sget-object v0, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    const-string v1, "(none)"

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Lcom/cerience/reader/pdf/GlobalParams;->parseLine(Ljava/lang/String;Ljava/lang/String;I)V

    .line 37
    return-void
.end method

.method public setTextEncoding(Ljava/lang/String;)V
    .locals 1
    .param p1, "encodingName"    # Ljava/lang/String;

    .prologue
    .line 363
    sget-object v0, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GlobalParams;->setTextEncoding(Ljava/lang/String;)V

    .line 364
    return-void
.end method
