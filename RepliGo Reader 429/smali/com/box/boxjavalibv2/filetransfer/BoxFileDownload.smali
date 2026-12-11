.class public Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;
.super Ljava/lang/Object;
.source "BoxFileDownload.java"


# static fields
.field private static final DOWNLOAD_BUFFER_SIZE:I = 0x1000


# instance fields
.field private mBytesTransferred:J

.field private final mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

.field private final mFileId:Ljava/lang/String;

.field private mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

.field private final mRestClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

.field private progressUpdateInterval:I


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/restclientv2/interfaces/IBoxRESTClient;Ljava/lang/String;)V
    .locals 2
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "restClient"    # Lcom/box/restclientv2/interfaces/IBoxRESTClient;
    .param p3, "fileId"    # Ljava/lang/String;

    .prologue
    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const/16 v0, 0x12c

    iput v0, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->progressUpdateInterval:I

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mBytesTransferred:J

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .line 65
    iput-object p1, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    .line 66
    iput-object p3, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mFileId:Ljava/lang/String;

    .line 67
    iput-object p2, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mRestClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .line 68
    return-void
.end method

.method private copyOut(Ljava/io/InputStream;[Ljava/io/OutputStream;)V
    .locals 13
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .param p2, "outputStreams"    # [Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 203
    const/16 v9, 0x1000

    new-array v0, v9, [B

    .line 204
    .local v0, "buffer":[B
    const/4 v1, 0x0

    .line 205
    .local v1, "bufferLength":I
    const-wide/16 v7, 0x0

    .line 207
    .local v7, "lastOnProgressPost":J
    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    if-gtz v1, :cond_1

    .line 224
    const/4 v5, 0x0

    .line 225
    .local v5, "exception":Ljava/io/IOException;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    array-length v9, p2

    if-lt v6, v9, :cond_6

    .line 234
    invoke-static {p1}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 235
    if-eqz v5, :cond_7

    .line 236
    throw v5

    .line 208
    .end local v5    # "exception":Ljava/io/IOException;
    .end local v6    # "i":I
    :cond_1
    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 209
    new-instance v9, Ljava/lang/InterruptedException;

    invoke-direct {v9}, Ljava/lang/InterruptedException;-><init>()V

    throw v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 222
    :catchall_0
    move-exception v9

    .line 224
    const/4 v5, 0x0

    .line 225
    .restart local v5    # "exception":Ljava/io/IOException;
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_2
    array-length v10, p2

    if-lt v6, v10, :cond_4

    .line 234
    invoke-static {p1}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 235
    if-eqz v5, :cond_5

    .line 236
    throw v5

    .line 211
    .end local v5    # "exception":Ljava/io/IOException;
    .end local v6    # "i":I
    :cond_2
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_3
    :try_start_2
    array-length v9, p2

    if-lt v6, v9, :cond_3

    .line 214
    iget-wide v9, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mBytesTransferred:J

    int-to-long v11, v1

    add-long/2addr v9, v11

    iput-wide v9, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mBytesTransferred:J

    .line 215
    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    .line 216
    .local v2, "currTime":J
    iget-object v9, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    if-eqz v9, :cond_0

    sub-long v9, v2, v7

    iget v11, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->progressUpdateInterval:I

    int-to-long v11, v11

    cmp-long v9, v9, v11

    if-lez v9, :cond_0

    .line 217
    move-wide v7, v2

    .line 218
    iget-object v9, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    iget-wide v10, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mBytesTransferred:J

    invoke-interface {v9, v10, v11}, Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;->onProgress(J)V

    goto :goto_0

    .line 212
    .end local v2    # "currTime":J
    :cond_3
    aget-object v9, p2, v6

    const/4 v10, 0x0

    invoke-virtual {v9, v0, v10, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 211
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 227
    .restart local v5    # "exception":Ljava/io/IOException;
    :cond_4
    :try_start_3
    aget-object v10, p2, v6

    invoke-virtual {v10}, Ljava/io/OutputStream;->flush()V

    .line 228
    aget-object v10, p2, v6

    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 225
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 230
    :catch_0
    move-exception v4

    .line 231
    .local v4, "e":Ljava/io/IOException;
    move-object v5, v4

    goto :goto_4

    .line 238
    .end local v4    # "e":Ljava/io/IOException;
    :cond_5
    throw v9

    .line 227
    :cond_6
    :try_start_4
    aget-object v9, p2, v6

    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 228
    aget-object v9, p2, v6

    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 225
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 230
    :catch_1
    move-exception v4

    .line 231
    .restart local v4    # "e":Ljava/io/IOException;
    move-object v5, v4

    goto :goto_5

    .line 239
    .end local v4    # "e":Ljava/io/IOException;
    :cond_7
    return-void
.end method


# virtual methods
.method public execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Ljava/io/InputStream;
    .locals 7
    .param p1, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 168
    new-instance v1, Lcom/box/boxjavalibv2/requests/DownloadFileRequest;

    iget-object v5, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    iget-object v6, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mFileId:Ljava/lang/String;

    invoke-direct {v1, v5, p2, v6, p3}, Lcom/box/boxjavalibv2/requests/DownloadFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 169
    .local v1, "request":Lcom/box/boxjavalibv2/requests/DownloadFileRequest;
    invoke-virtual {v1, p1}, Lcom/box/boxjavalibv2/requests/DownloadFileRequest;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V

    .line 170
    iget-object v5, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mRestClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    invoke-interface {v5, v1}, Lcom/box/restclientv2/interfaces/IBoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v2

    check-cast v2, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 171
    .local v2, "response":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    new-instance v3, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;

    invoke-direct {v3}, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;-><init>()V

    .line 172
    .local v3, "responseParser":Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;
    new-instance v0, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;

    invoke-direct {v0, p2}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 173
    .local v0, "errorParser":Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
    invoke-virtual {v2, v3, v0}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;

    move-result-object v4

    .line 174
    .local v4, "result":Ljava/lang/Object;
    instance-of v5, v4, Lcom/box/boxjavalibv2/dao/BoxServerError;

    if-eqz v5, :cond_0

    .line 175
    new-instance v5, Lcom/box/boxjavalibv2/exceptions/BoxServerException;

    check-cast v4, Lcom/box/boxjavalibv2/dao/BoxServerError;

    .end local v4    # "result":Ljava/lang/Object;
    invoke-direct {v5, v4}, Lcom/box/boxjavalibv2/exceptions/BoxServerException;-><init>(Lcom/box/boxjavalibv2/dao/BoxServerError;)V

    throw v5

    .line 177
    .restart local v4    # "result":Ljava/lang/Object;
    :cond_0
    check-cast v4, Ljava/io/InputStream;

    .end local v4    # "result":Ljava/lang/Object;
    return-object v4
.end method

.method public execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 3
    .param p1, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p2, "destination"    # Ljava/io/File;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Ljava/lang/InterruptedException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 143
    const/4 v1, 0x1

    new-array v0, v1, [Ljava/io/OutputStream;

    .line 144
    .local v0, "streams":[Ljava/io/OutputStream;
    const/4 v1, 0x0

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    aput-object v2, v0, v1

    .line 145
    invoke-virtual {p0, p1, v0, p3, p4}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;[Ljava/io/OutputStream;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 146
    return-void
.end method

.method public execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;[Ljava/io/OutputStream;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 1
    .param p1, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p2, "outputStreams"    # [Ljava/io/OutputStream;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Ljava/lang/InterruptedException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 114
    invoke-virtual {p0, p1, p3, p4}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Ljava/io/InputStream;

    move-result-object v0

    .line 115
    .local v0, "result":Ljava/io/InputStream;
    invoke-direct {p0, v0, p2}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->copyOut(Ljava/io/InputStream;[Ljava/io/OutputStream;)V

    .line 116
    return-void
.end method

.method public getBytesTransferred()J
    .locals 2

    .prologue
    .line 186
    iget-wide v0, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mBytesTransferred:J

    return-wide v0
.end method

.method public setProgressListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .prologue
    .line 77
    iput-object p1, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->mListener:Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .line 78
    return-void
.end method

.method public setProgressUpdateInterval(I)V
    .locals 0
    .param p1, "time"    # I

    .prologue
    .line 87
    iput p1, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->progressUpdateInterval:I

    .line 88
    return-void
.end method
