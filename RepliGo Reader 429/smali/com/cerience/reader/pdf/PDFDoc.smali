.class Lcom/cerience/reader/pdf/PDFDoc;
.super Ljava/lang/Object;
.source "PDFDoc.java"


# static fields
.field private static final headerSearchSize:I = 0x400


# instance fields
.field private catalog:Lcom/cerience/reader/pdf/Catalog;

.field private file:Ljava/io/RandomAccessFile;

.field private fileName:Ljava/lang/String;

.field guiData:Ljava/lang/Object;

.field private outline:Lcom/cerience/reader/pdf/Outline;

.field private pdfVersion:D

.field private str:Lcom/cerience/reader/pdf/BaseStream;

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/BaseStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3
    .param p1, "strA"    # Lcom/cerience/reader/pdf/BaseStream;
    .param p2, "ownerPassword"    # Ljava/lang/String;
    .param p3, "userPassword"    # Ljava/lang/String;
    .param p4, "guiDataA"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p4, p0, Lcom/cerience/reader/pdf/PDFDoc;->guiData:Ljava/lang/Object;

    .line 117
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/BaseStream;->getFileName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 118
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/BaseStream;->getFileName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    .line 122
    :goto_0
    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 123
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    .line 124
    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 125
    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    .line 126
    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->outline:Lcom/cerience/reader/pdf/Outline;

    .line 129
    :try_start_0
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/PDFDoc;->setup(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/DamagedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/cerience/reader/pdf/EncryptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/cerience/reader/pdf/BadCatalogException; {:try_start_0 .. :try_end_0} :catch_2

    .line 140
    return-void

    .line 120
    :cond_0
    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    goto :goto_0

    .line 130
    :catch_0
    move-exception v0

    .line 131
    .local v0, "e":Lcom/cerience/reader/pdf/DamagedException;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 132
    throw v0

    .line 133
    .end local v0    # "e":Lcom/cerience/reader/pdf/DamagedException;
    :catch_1
    move-exception v0

    .line 134
    .local v0, "e":Lcom/cerience/reader/pdf/EncryptedException;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 135
    throw v0

    .line 136
    .end local v0    # "e":Lcom/cerience/reader/pdf/EncryptedException;
    :catch_2
    move-exception v0

    .line 137
    .local v0, "e":Lcom/cerience/reader/pdf/BadCatalogException;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 138
    throw v0
.end method

.method constructor <init>(Ljava/io/RandomAccessFile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 8
    .param p1, "fileA"    # Ljava/io/RandomAccessFile;
    .param p2, "ownerPassword"    # Ljava/lang/String;
    .param p3, "userPassword"    # Ljava/lang/String;
    .param p4, "guiDataA"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 153
    iput-object p4, p0, Lcom/cerience/reader/pdf/PDFDoc;->guiData:Ljava/lang/Object;

    .line 154
    iput-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 155
    iput-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    .line 156
    iput-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->outline:Lcom/cerience/reader/pdf/Outline;

    .line 160
    :try_start_0
    new-instance v0, Lcom/cerience/reader/pdf/FileStream;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/FileStream;-><init>(Ljava/io/RandomAccessFile;IZILcom/cerience/reader/pdf/PDFDict;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    .line 170
    :goto_0
    :try_start_1
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/PDFDoc;->setup(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/cerience/reader/pdf/DamagedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/cerience/reader/pdf/EncryptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/cerience/reader/pdf/BadCatalogException; {:try_start_1 .. :try_end_1} :catch_2

    .line 184
    return-void

    .line 171
    :catch_0
    move-exception v6

    .line 172
    .local v6, "e":Lcom/cerience/reader/pdf/DamagedException;
    iput-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 173
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 174
    throw v6

    .line 175
    .end local v6    # "e":Lcom/cerience/reader/pdf/DamagedException;
    :catch_1
    move-exception v6

    .line 176
    .local v6, "e":Lcom/cerience/reader/pdf/EncryptedException;
    iput-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 177
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 178
    throw v6

    .line 179
    .end local v6    # "e":Lcom/cerience/reader/pdf/EncryptedException;
    :catch_2
    move-exception v6

    .line 180
    .local v6, "e":Lcom/cerience/reader/pdf/BadCatalogException;
    iput-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 181
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 182
    throw v6

    .line 161
    .end local v6    # "e":Lcom/cerience/reader/pdf/BadCatalogException;
    :catch_3
    move-exception v0

    goto :goto_0
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 8
    .param p1, "fileNameA"    # Ljava/lang/String;
    .param p2, "ownerPassword"    # Ljava/lang/String;
    .param p3, "userPassword"    # Ljava/lang/String;
    .param p4, "guiDataA"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/OpenFileException;,
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p4, p0, Lcom/cerience/reader/pdf/PDFDoc;->guiData:Ljava/lang/Object;

    .line 72
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 74
    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    .line 75
    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 76
    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    .line 77
    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->outline:Lcom/cerience/reader/pdf/Outline;

    .line 81
    :try_start_0
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    :try_start_1
    new-instance v0, Lcom/cerience/reader/pdf/FileStream;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/FileStream;-><init>(Ljava/io/RandomAccessFile;IZILcom/cerience/reader/pdf/PDFDict;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4

    .line 94
    :goto_0
    :try_start_2
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/PDFDoc;->setup(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lcom/cerience/reader/pdf/DamagedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/cerience/reader/pdf/EncryptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lcom/cerience/reader/pdf/BadCatalogException; {:try_start_2 .. :try_end_2} :catch_3

    .line 105
    return-void

    .line 82
    :catch_0
    move-exception v7

    .line 83
    .local v7, "exc":Ljava/io/FileNotFoundException;
    new-instance v0, Lcom/cerience/reader/pdf/OpenFileException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Couldn\'t open file \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/OpenFileException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    .end local v7    # "exc":Ljava/io/FileNotFoundException;
    :catch_1
    move-exception v6

    .line 96
    .local v6, "e":Lcom/cerience/reader/pdf/DamagedException;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 97
    throw v6

    .line 98
    .end local v6    # "e":Lcom/cerience/reader/pdf/DamagedException;
    :catch_2
    move-exception v6

    .line 99
    .local v6, "e":Lcom/cerience/reader/pdf/EncryptedException;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 100
    throw v6

    .line 101
    .end local v6    # "e":Lcom/cerience/reader/pdf/EncryptedException;
    :catch_3
    move-exception v6

    .line 102
    .local v6, "e":Lcom/cerience/reader/pdf/BadCatalogException;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->close()V

    .line 103
    throw v6

    .line 89
    .end local v6    # "e":Lcom/cerience/reader/pdf/BadCatalogException;
    :catch_4
    move-exception v0

    goto :goto_0
.end method

.method private setup(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "ownerPassword"    # Ljava/lang/String;
    .param p2, "userPassword"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/DamagedException;,
            Lcom/cerience/reader/pdf/EncryptedException;,
            Lcom/cerience/reader/pdf/BadCatalogException;
        }
    .end annotation

    .prologue
    const/4 v5, 0x2

    .line 191
    iget-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/BaseStream;->reset()V

    .line 194
    iget-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->guiData:Ljava/lang/Object;

    instance-of v2, v2, Lcom/cerience/reader/render/PDFObserver;

    if-eqz v2, :cond_2

    .line 195
    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->guiData:Ljava/lang/Object;

    check-cast v1, Lcom/cerience/reader/render/PDFObserver;

    .line 201
    .local v1, "pdfObserver":Lcom/cerience/reader/render/PDFObserver;
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDoc;->checkHeader()Z

    .line 204
    if-eqz v1, :cond_0

    .line 205
    const/16 v2, 0xa

    invoke-interface {v1, v5, v2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 207
    :cond_0
    new-instance v2, Lcom/cerience/reader/pdf/XRef;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-direct {v2, v3, v1}, Lcom/cerience/reader/pdf/XRef;-><init>(Lcom/cerience/reader/pdf/BaseStream;Lcom/cerience/reader/render/PDFObserver;)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 208
    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 239
    :cond_1
    :goto_1
    return-void

    .line 197
    .end local v1    # "pdfObserver":Lcom/cerience/reader/render/PDFObserver;
    :cond_2
    const/4 v1, 0x0

    .restart local v1    # "pdfObserver":Lcom/cerience/reader/render/PDFObserver;
    goto :goto_0

    .line 213
    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/PDFDoc;->checkEncryption(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 214
    new-instance v2, Lcom/cerience/reader/pdf/EncryptedException;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/EncryptedException;-><init>()V

    throw v2

    .line 218
    :cond_4
    if-eqz v1, :cond_5

    .line 219
    const/16 v2, 0x32

    invoke-interface {v1, v5, v2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 222
    :cond_5
    :try_start_0
    new-instance v2, Lcom/cerience/reader/pdf/Catalog;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/Catalog;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 226
    if-eqz v1, :cond_6

    invoke-interface {v1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 231
    :cond_6
    if-eqz v1, :cond_7

    .line 232
    const/16 v2, 0x55

    invoke-interface {v1, v5, v2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 234
    :cond_7
    new-instance v2, Lcom/cerience/reader/pdf/Outline;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/Catalog;->getOutline()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Outline;-><init>(Ljava/lang/Object;Lcom/cerience/reader/pdf/XRef;)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/PDFDoc;->outline:Lcom/cerience/reader/pdf/Outline;

    .line 236
    if-eqz v1, :cond_1

    .line 237
    const/16 v2, 0x64

    invoke-interface {v1, v5, v2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    goto :goto_1

    .line 223
    :catch_0
    move-exception v0

    .line 224
    .local v0, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    new-instance v2, Lcom/cerience/reader/pdf/BadCatalogException;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/BadCatalogException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method checkEncryption(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 10
    .param p1, "ownerPassword"    # Ljava/lang/String;
    .param p2, "userPassword"    # Ljava/lang/String;

    .prologue
    .line 288
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->getTrailerDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    const-string v1, "/Encrypt"

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 289
    .local v7, "encrypt":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_3

    .line 290
    invoke-static {p0, v7}, Lcom/cerience/reader/pdf/SecurityHandler;->make(Lcom/cerience/reader/pdf/PDFDoc;Ljava/lang/Object;)Lcom/cerience/reader/pdf/SecurityHandler;

    move-result-object v9

    .local v9, "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    if-eqz v9, :cond_2

    .line 291
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->isUnencrypted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 293
    const/4 v8, 0x1

    .line 315
    .end local v9    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    .local v8, "ret":Z
    :goto_0
    return v8

    .line 294
    .end local v8    # "ret":Z
    .restart local v9    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    :cond_0
    invoke-virtual {v9, p1, p2}, Lcom/cerience/reader/pdf/SecurityHandler;->checkEncryption(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 296
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->getPermissionFlags()I

    move-result v1

    .line 297
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->getOwnerPasswordOk()Z

    move-result v2

    .line 298
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->getFileKey()[B

    move-result-object v3

    .line 299
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->getFileKeyLength()I

    move-result v4

    .line 300
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->getEncVersion()I

    move-result v5

    .line 301
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/SecurityHandler;->getEncAlgorithm()I

    move-result v6

    .line 296
    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/XRef;->setEncryption(IZ[BIII)V

    .line 302
    const/4 v8, 0x1

    .line 303
    .restart local v8    # "ret":Z
    goto :goto_0

    .line 305
    .end local v8    # "ret":Z
    :cond_1
    const/4 v8, 0x0

    .line 307
    .restart local v8    # "ret":Z
    goto :goto_0

    .line 309
    .end local v8    # "ret":Z
    :cond_2
    const/4 v8, 0x0

    .line 311
    .restart local v8    # "ret":Z
    goto :goto_0

    .line 313
    .end local v8    # "ret":Z
    .end local v9    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    :cond_3
    const/4 v8, 0x1

    .restart local v8    # "ret":Z
    goto :goto_0
.end method

.method checkHeader()Z
    .locals 11

    .prologue
    const/16 v8, 0x400

    const/4 v10, -0x1

    .line 250
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lcom/cerience/reader/pdf/PDFDoc;->pdfVersion:D

    .line 251
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v8}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 252
    .local v2, "hdrBuf1":Ljava/lang/StringBuffer;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-lt v4, v8, :cond_1

    .line 258
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 259
    .local v3, "hdrBuf2":Ljava/lang/String;
    const-string v6, "%PDF-"

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 260
    if-gez v4, :cond_2

    .line 261
    const-string v6, "May not be a PDF file (continuing anyway)"

    invoke-static {v10, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 262
    const/4 v6, 0x0

    .line 280
    :goto_1
    return v6

    .line 253
    .end local v3    # "hdrBuf2":Ljava/lang/String;
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/BaseStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-eq v0, v10, :cond_0

    .line 256
    int-to-char v6, v0

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 252
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 264
    .end local v0    # "c":I
    .restart local v3    # "hdrBuf2":Ljava/lang/String;
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v6, v4}, Lcom/cerience/reader/pdf/BaseStream;->moveStart(I)V

    .line 265
    add-int/lit8 v5, v4, 0x5

    .line 266
    .local v5, "j":I
    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_3

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 269
    :cond_3
    add-int/lit8 v6, v4, 0x5

    :try_start_0
    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    iput-wide v6, p0, Lcom/cerience/reader/pdf/PDFDoc;->pdfVersion:D

    .line 270
    iget-wide v6, p0, Lcom/cerience/reader/pdf/PDFDoc;->pdfVersion:D

    const-wide v8, 0x3ffb339c0ebedfa4L    # 1.7001

    cmpl-double v6, v6, v8

    if-lez v6, :cond_4

    .line 271
    const/4 v6, -0x1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "PDF version "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v4, 0x5

    invoke-virtual {v3, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 272
    const-string v8, " -- supports version "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 273
    const-string v8, "1.7"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 274
    const-string v8, " (continuing anyway)"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 271
    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 280
    :cond_4
    :goto_3
    const/4 v6, 0x1

    goto :goto_1

    .line 267
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 276
    :catch_0
    move-exception v1

    .line 277
    .local v1, "exc":Ljava/lang/NumberFormatException;
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Weird PDF version string \'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 278
    add-int/lit8 v7, v4, 0x5

    invoke-virtual {v3, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \'(continuing anyway)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 277
    invoke-static {v10, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_3
.end method

.method close()V
    .locals 1

    .prologue
    .line 322
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/BaseStream;->close()V

    .line 323
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    .line 325
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 329
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->objCacheClear()V

    .line 331
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 333
    :cond_1
    return-void

    .line 326
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method declared-synchronized displayPage(Lcom/cerience/reader/pdf/OutputDev;IIIIZZZ)V
    .locals 9
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "page"    # I
    .param p3, "hDPI"    # I
    .param p4, "vDPI"    # I
    .param p5, "rotate"    # I
    .param p6, "useMediaBox"    # Z
    .param p7, "crop"    # Z
    .param p8, "printing"    # Z

    .prologue
    .line 451
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    .line 452
    iget-object v8, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    move-object v1, p1

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    .line 451
    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/Page;->display(Lcom/cerience/reader/pdf/OutputDev;IIIZZZLcom/cerience/reader/pdf/Catalog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 453
    monitor-exit p0

    return-void

    .line 451
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized displayPageSlice(Lcom/cerience/reader/pdf/OutputDev;IIIIZZZIIII)V
    .locals 13
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "page"    # I
    .param p3, "hDPI"    # I
    .param p4, "vDPI"    # I
    .param p5, "rotate"    # I
    .param p6, "useMediaBox"    # Z
    .param p7, "crop"    # Z
    .param p8, "printing"    # Z
    .param p9, "sliceX"    # I
    .param p10, "sliceY"    # I
    .param p11, "sliceW"    # I
    .param p12, "sliceH"    # I

    .prologue
    .line 488
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    .line 491
    iget-object v12, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    move-object v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p9

    move/from16 v8, p10

    move/from16 v9, p11

    move/from16 v10, p12

    move/from16 v11, p8

    .line 488
    invoke-virtual/range {v0 .. v12}, Lcom/cerience/reader/pdf/Page;->displaySlice(Lcom/cerience/reader/pdf/OutputDev;IIIZZIIIIZLcom/cerience/reader/pdf/Catalog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 492
    monitor-exit p0

    return-void

    .line 488
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized displayPages(Lcom/cerience/reader/pdf/OutputDev;IIIIIZZZ)V
    .locals 9
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "firstPage"    # I
    .param p3, "lastPage"    # I
    .param p4, "hDPI"    # I
    .param p5, "vDPI"    # I
    .param p6, "rotate"    # I
    .param p7, "useMediaBox"    # Z
    .param p8, "crop"    # Z
    .param p9, "printing"    # Z

    .prologue
    .line 468
    monitor-enter p0

    move v2, p2

    .local v2, "page":I
    :goto_0
    if-le v2, p3, :cond_0

    .line 471
    monitor-exit p0

    return-void

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v3, p4

    move v4, p5

    move v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    .line 469
    :try_start_0
    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/PDFDoc;->displayPage(Lcom/cerience/reader/pdf/OutputDev;IIIIZZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method findDest(Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkDest;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 514
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->findDest(Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkDest;

    move-result-object v0

    return-object v0
.end method

.method findPage(Lcom/cerience/reader/pdf/PDFRef;)I
    .locals 1
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 499
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->findPage(Lcom/cerience/reader/pdf/PDFRef;)I

    move-result v0

    return v0
.end method

.method getBaseStream()Lcom/cerience/reader/pdf/BaseStream;
    .locals 1

    .prologue
    .line 373
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    return-object v0
.end method

.method getCatalog()Lcom/cerience/reader/pdf/Catalog;
    .locals 1

    .prologue
    .line 366
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    return-object v0
.end method

.method getDocInfo()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 609
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->getDocInfo()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getDocInfoNF()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 617
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->getDocInfoNF()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getFileName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 339
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method getFileSize()J
    .locals 2

    .prologue
    .line 347
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    if-eqz v0, :cond_0

    .line 348
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    .line 352
    :goto_0
    return-wide v0

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    if-eqz v0, :cond_1

    .line 350
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    .line 351
    :catch_0
    move-exception v0

    .line 352
    :cond_1
    const-wide/16 v0, 0x0

    goto :goto_0
.end method

.method getGUIData()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 659
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->guiData:Ljava/lang/Object;

    return-object v0
.end method

.method getLinks(I)Lcom/cerience/reader/pdf/Links;
    .locals 2
    .param p1, "page"    # I

    .prologue
    .line 506
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Page;->getLinks(Lcom/cerience/reader/pdf/Catalog;)Lcom/cerience/reader/pdf/Links;

    move-result-object v0

    return-object v0
.end method

.method getNumPages()I
    .locals 1

    .prologue
    .line 419
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Catalog;->getNumPages()I

    move-result v0

    return v0
.end method

.method getOutline()Lcom/cerience/reader/pdf/Outline;
    .locals 1

    .prologue
    .line 528
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->outline:Lcom/cerience/reader/pdf/Outline;

    return-object v0
.end method

.method getPDFVersion()D
    .locals 2

    .prologue
    .line 624
    iget-wide v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->pdfVersion:D

    return-wide v0
.end method

.method getPageCropHeight(I)I
    .locals 1
    .param p1, "page"    # I

    .prologue
    .line 405
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getCropHeight()I

    move-result v0

    return v0
.end method

.method getPageCropWidth(I)I
    .locals 1
    .param p1, "page"    # I

    .prologue
    .line 397
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getCropWidth()I

    move-result v0

    return v0
.end method

.method getPageMediaHeight(I)I
    .locals 1
    .param p1, "page"    # I

    .prologue
    .line 389
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getMediaHeight()I

    move-result v0

    return v0
.end method

.method getPageMediaWidth(I)I
    .locals 1
    .param p1, "page"    # I

    .prologue
    .line 381
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getMediaWidth()I

    move-result v0

    return v0
.end method

.method getPageRotate(I)I
    .locals 1
    .param p1, "page"    # I

    .prologue
    .line 412
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Page;->getRotate()I

    move-result v0

    return v0
.end method

.method getStructTreeRoot()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 434
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Catalog;->getStructTreeRoot()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getXRef()Lcom/cerience/reader/pdf/XRef;
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    return-object v0
.end method

.method isEncrypted()Z
    .locals 1

    .prologue
    .line 535
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v0

    return v0
.end method

.method isLinearized()Z
    .locals 15

    .prologue
    const/4 v14, 0x0

    const/4 v13, 0x1

    .line 582
    new-instance v1, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 583
    .local v1, "obj1":Lcom/cerience/reader/pdf/PDFObject;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 584
    .local v2, "obj2":Lcom/cerience/reader/pdf/PDFObject;
    new-instance v3, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 585
    .local v3, "obj3":Lcom/cerience/reader/pdf/PDFObject;
    new-instance v4, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v4}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 586
    .local v4, "obj4":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v0, 0x0

    .line 587
    .local v0, "lin":Z
    new-instance v6, Lcom/cerience/reader/pdf/Parser;

    iget-object v7, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 588
    new-instance v8, Lcom/cerience/reader/pdf/Lexer;

    iget-object v9, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 589
    iget-object v10, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    iget-object v11, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/BaseStream;->getStart()I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v10, v11, v14, v14, v12}, Lcom/cerience/reader/pdf/BaseStream;->makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v10

    .line 588
    invoke-direct {v8, v9, v10}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    .line 587
    invoke-direct {v6, v7, v8, v13}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    .line 591
    .local v6, "parser":Lcom/cerience/reader/pdf/Parser;
    invoke-virtual {v6, v1}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 592
    invoke-virtual {v6, v2}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 593
    invoke-virtual {v6, v3}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 594
    invoke-virtual {v6, v4}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 595
    iget v7, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v7, v13, :cond_0

    iget v7, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v7, v13, :cond_0

    .line 596
    iget v7, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v8, 0x5

    if-ne v7, v8, :cond_0

    iget-object v7, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v8, "obj"

    if-ne v7, v8, :cond_0

    iget v7, v4, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v8, 0x8

    if-ne v7, v8, :cond_0

    .line 597
    iget-object v7, v4, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    const-string v8, "/Linearized"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 598
    .local v5, "obj5":Ljava/lang/Object;
    instance-of v7, v5, Ljava/lang/Number;

    if-eqz v7, :cond_0

    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj5":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmpl-double v7, v7, v9

    if-lez v7, :cond_0

    .line 599
    const/4 v0, 0x1

    .line 602
    :cond_0
    return v0
.end method

.method okToAddNotes(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 563
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/XRef;->okToAddNotes(Z)Z

    move-result v0

    return v0
.end method

.method okToChange(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 549
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/XRef;->okToChange(Z)Z

    move-result v0

    return v0
.end method

.method okToCopy(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 556
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/XRef;->okToCopy(Z)Z

    move-result v0

    return v0
.end method

.method okToFillForms(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 570
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/XRef;->okToFillForms(Z)Z

    move-result v0

    return v0
.end method

.method okToPrint(Z)Z
    .locals 1
    .param p1, "ignoreOwnerPW"    # Z

    .prologue
    .line 542
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/XRef;->okToPrint(Z)Z

    move-result v0

    return v0
.end method

.method processLinks(Lcom/cerience/reader/pdf/OutputDev;I)V
    .locals 2
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "page"    # I

    .prologue
    .line 521
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/pdf/Catalog;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/pdf/Page;->processLinks(Lcom/cerience/reader/pdf/OutputDev;Lcom/cerience/reader/pdf/Catalog;)V

    .line 522
    return-void
.end method

.method readMetadata()Ljava/lang/String;
    .locals 1

    .prologue
    .line 427
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->catalog:Lcom/cerience/reader/pdf/Catalog;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Catalog;->readMetadata()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method reopenAs(Ljava/lang/String;)V
    .locals 12
    .param p1, "fileNameA"    # Ljava/lang/String;

    .prologue
    .line 633
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 634
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    .line 635
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFDoc;->fileName:Ljava/lang/String;

    .line 637
    new-instance v0, Lcom/cerience/reader/pdf/FileStream;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/PDFDoc;->file:Ljava/io/RandomAccessFile;

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/FileStream;-><init>(Ljava/io/RandomAccessFile;IZILcom/cerience/reader/pdf/PDFDict;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    .line 638
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDoc;->str:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->setBaseStream(Lcom/cerience/reader/pdf/BaseStream;)V

    .line 640
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDoc;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/XRef;->getObjCache()Ljava/util/Hashtable;

    move-result-object v9

    .line 641
    .local v9, "objCache":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    invoke-virtual {v9}, Ljava/util/Hashtable;->entrySet()Ljava/util/Set;

    move-result-object v11

    .line 642
    .local v11, "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .line 643
    .local v7, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 656
    .end local v7    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    .end local v9    # "objCache":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    .end local v11    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    :goto_1
    return-void

    .line 644
    .restart local v7    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    .restart local v9    # "objCache":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    .restart local v11    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    :cond_1
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 645
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/ref/WeakReference;

    .line 646
    .local v10, "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;"
    invoke-virtual {v10}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v8

    .line 647
    .local v8, "obj":Ljava/lang/Object;
    if-eqz v8, :cond_0

    .line 648
    instance-of v0, v8, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v0, :cond_0

    .line 649
    invoke-interface {v7}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 653
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    .end local v7    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    .end local v8    # "obj":Ljava/lang/Object;
    .end local v9    # "objCache":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;"
    .end local v10    # "ref":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;"
    .end local v11    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/lang/ref/WeakReference<Ljava/lang/Object;>;>;>;"
    :catch_0
    move-exception v0

    goto :goto_1
.end method
