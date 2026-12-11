.class Lcom/cerience/reader/pdf/FileGetCharFunc;
.super Lcom/cerience/reader/pdf/GetCharFunc;
.source "FileGetCharFunc.java"


# instance fields
.field private f:Ljava/io/RandomAccessFile;


# direct methods
.method constructor <init>(Ljava/io/RandomAccessFile;)V
    .locals 0
    .param p1, "fA"    # Ljava/io/RandomAccessFile;

    .prologue
    .line 26
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GetCharFunc;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/cerience/reader/pdf/FileGetCharFunc;->f:Ljava/io/RandomAccessFile;

    .line 28
    return-void
.end method


# virtual methods
.method getChar()I
    .locals 3

    .prologue
    .line 32
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/FileGetCharFunc;->f:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->read()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    return v1

    .line 33
    :catch_0
    move-exception v0

    .line 34
    .local v0, "exc":Ljava/io/IOException;
    new-instance v1, Lcom/cerience/reader/pdf/PDFIOException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/PDFIOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
