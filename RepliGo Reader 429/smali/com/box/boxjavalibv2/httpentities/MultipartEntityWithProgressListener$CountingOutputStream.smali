.class Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;
.super Ljava/io/FilterOutputStream;
.source "MultipartEntityWithProgressListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CountingOutputStream"
.end annotation


# instance fields
.field private bytesBransferred:J

.field private lastOnProgressPost:J

.field private final mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V
    .locals 2
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "progressListener"    # Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .prologue
    const-wide/16 v0, 0x0

    .line 133
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 122
    iput-wide v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->lastOnProgressPost:J

    .line 134
    iput-object p2, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .line 135
    iput-wide v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->bytesBransferred:J

    .line 136
    return-void
.end method


# virtual methods
.method public getBytesTransferred()J
    .locals 2

    .prologue
    .line 167
    iget-wide v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->bytesBransferred:J

    return-wide v0
.end method

.method public write([BII)V
    .locals 7
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 141
    :try_start_0
    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v3, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    :cond_0
    :goto_0
    iget-wide v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->bytesBransferred:J

    int-to-long v5, p3

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->bytesBransferred:J

    .line 149
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 150
    .local v0, "currTime":J
    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    if-eqz v3, :cond_1

    iget-wide v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->lastOnProgressPost:J

    sub-long v3, v0, v3

    invoke-static {}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->access$0()I

    move-result v5

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 151
    iput-wide v0, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->lastOnProgressPost:J

    .line 152
    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    iget-wide v4, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->bytesBransferred:J

    invoke-interface {v3, v4, v5}, Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;->onProgress(J)V

    .line 155
    :cond_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    if-eqz v3, :cond_2

    .line 156
    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    invoke-interface {v3}, Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;->onCanceled()V

    .line 157
    new-instance v3, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$InterruptedMultipartException;

    invoke-direct {v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$InterruptedMultipartException;-><init>()V

    throw v3

    .line 143
    .end local v0    # "currTime":J
    :catch_0
    move-exception v2

    .line 144
    .local v2, "e":Ljava/io/IOException;
    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    if-eqz v3, :cond_0

    .line 145
    iget-object v3, p0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$CountingOutputStream;->mProgresslistener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    invoke-interface {v3, v2}, Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;->onIOException(Ljava/io/IOException;)V

    goto :goto_0

    .line 159
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v0    # "currTime":J
    :cond_2
    return-void
.end method
