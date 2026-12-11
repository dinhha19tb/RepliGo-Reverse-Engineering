.class final Lcom/google/api/client/http/javanet/NetHttpRequest;
.super Lcom/google/api/client/http/LowLevelHttpRequest;
.source "NetHttpRequest.java"


# instance fields
.field private final connection:Ljava/net/HttpURLConnection;

.field private content:Lcom/google/api/client/http/HttpContent;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "requestMethod"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 37
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-direct {p0, p1, v0}, Lcom/google/api/client/http/javanet/NetHttpRequest;-><init>(Ljava/lang/String;Ljava/net/HttpURLConnection;)V

    .line 38
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/net/HttpURLConnection;)V
    .locals 1
    .param p1, "requestMethod"    # Ljava/lang/String;
    .param p2, "connection"    # Ljava/net/HttpURLConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/ProtocolException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 40
    invoke-direct {p0}, Lcom/google/api/client/http/LowLevelHttpRequest;-><init>()V

    .line 41
    iput-object p2, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->connection:Ljava/net/HttpURLConnection;

    .line 42
    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 44
    invoke-virtual {p2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 45
    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    return-void
.end method

.method public execute()Lcom/google/api/client/http/LowLevelHttpResponse;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v13, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 60
    iget-object v0, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->connection:Ljava/net/HttpURLConnection;

    .line 62
    .local v0, "connection":Ljava/net/HttpURLConnection;
    iget-object v9, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    if-eqz v9, :cond_4

    .line 63
    iget-object v9, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    invoke-interface {v9}, Lcom/google/api/client/http/HttpContent;->getType()Ljava/lang/String;

    move-result-object v4

    .line 64
    .local v4, "contentType":Ljava/lang/String;
    if-eqz v4, :cond_0

    .line 65
    const-string v9, "Content-Type"

    invoke-virtual {p0, v9, v4}, Lcom/google/api/client/http/javanet/NetHttpRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_0
    iget-object v9, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    invoke-interface {v9}, Lcom/google/api/client/http/HttpContent;->getEncoding()Ljava/lang/String;

    move-result-object v1

    .line 68
    .local v1, "contentEncoding":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 69
    const-string v9, "Content-Encoding"

    invoke-virtual {p0, v9, v1}, Lcom/google/api/client/http/javanet/NetHttpRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_1
    iget-object v9, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    invoke-interface {v9}, Lcom/google/api/client/http/HttpContent;->getLength()J

    move-result-wide v2

    .line 72
    .local v2, "contentLength":J
    cmp-long v9, v2, v13

    if-ltz v9, :cond_2

    .line 73
    const-string v9, "Content-Length"

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0, v9, v12}, Lcom/google/api/client/http/javanet/NetHttpRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    :cond_2
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v6

    .line 76
    .local v6, "requestMethod":Ljava/lang/String;
    const-string v9, "POST"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "PUT"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 77
    :cond_3
    invoke-virtual {v0, v10}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 79
    cmp-long v9, v2, v13

    if-ltz v9, :cond_6

    const-wide/32 v9, 0x7fffffff

    cmp-long v9, v2, v9

    if-gtz v9, :cond_6

    .line 80
    long-to-int v9, v2

    invoke-virtual {v0, v9}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 84
    :goto_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .line 86
    .local v5, "out":Ljava/io/OutputStream;
    :try_start_0
    iget-object v9, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    invoke-interface {v9, v5}, Lcom/google/api/client/http/HttpContent;->writeTo(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    .line 98
    .end local v1    # "contentEncoding":Ljava/lang/String;
    .end local v2    # "contentLength":J
    .end local v4    # "contentType":Ljava/lang/String;
    .end local v5    # "out":Ljava/io/OutputStream;
    .end local v6    # "requestMethod":Ljava/lang/String;
    :cond_4
    :goto_1
    const/4 v8, 0x0

    .line 100
    .local v8, "successfulConnection":Z
    :try_start_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 101
    new-instance v7, Lcom/google/api/client/http/javanet/NetHttpResponse;

    invoke-direct {v7, v0}, Lcom/google/api/client/http/javanet/NetHttpResponse;-><init>(Ljava/net/HttpURLConnection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 102
    .local v7, "response":Lcom/google/api/client/http/javanet/NetHttpResponse;
    const/4 v8, 0x1

    .line 105
    if-nez v8, :cond_5

    .line 106
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-object v7

    .line 82
    .end local v7    # "response":Lcom/google/api/client/http/javanet/NetHttpResponse;
    .end local v8    # "successfulConnection":Z
    .restart local v1    # "contentEncoding":Ljava/lang/String;
    .restart local v2    # "contentLength":J
    .restart local v4    # "contentType":Ljava/lang/String;
    .restart local v6    # "requestMethod":Ljava/lang/String;
    :cond_6
    invoke-virtual {v0, v11}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    goto :goto_0

    .line 88
    .restart local v5    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v9

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    throw v9

    .line 93
    .end local v5    # "out":Ljava/io/OutputStream;
    :cond_7
    cmp-long v9, v2, v13

    if-nez v9, :cond_8

    move v9, v10

    :goto_2
    const-string v12, "%s with non-zero content length is not supported"

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v6, v10, v11

    invoke-static {v9, v12, v10}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_8
    move v9, v11

    goto :goto_2

    .line 105
    .end local v1    # "contentEncoding":Ljava/lang/String;
    .end local v2    # "contentLength":J
    .end local v4    # "contentType":Ljava/lang/String;
    .end local v6    # "requestMethod":Ljava/lang/String;
    .restart local v8    # "successfulConnection":Z
    :catchall_1
    move-exception v9

    if-nez v8, :cond_9

    .line 106
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    throw v9
.end method

.method public setContent(Lcom/google/api/client/http/HttpContent;)V
    .locals 0
    .param p1, "content"    # Lcom/google/api/client/http/HttpContent;

    .prologue
    .line 113
    iput-object p1, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    .line 114
    return-void
.end method

.method public setTimeout(II)V
    .locals 1
    .param p1, "connectTimeout"    # I
    .param p2, "readTimeout"    # I

    .prologue
    .line 54
    iget-object v0, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 55
    iget-object v0, p0, Lcom/google/api/client/http/javanet/NetHttpRequest;->connection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 56
    return-void
.end method
