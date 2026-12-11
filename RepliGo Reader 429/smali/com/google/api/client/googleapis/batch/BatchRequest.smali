.class public final Lcom/google/api/client/googleapis/batch/BatchRequest;
.super Ljava/lang/Object;
.source "BatchRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/api/client/googleapis/batch/BatchRequest$BatchInterceptor;,
        Lcom/google/api/client/googleapis/batch/BatchRequest$RequestInfo;
    }
.end annotation


# instance fields
.field private batchUrl:Lcom/google/api/client/http/GenericUrl;

.field private final requestFactory:Lcom/google/api/client/http/HttpRequestFactory;

.field requestInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/google/api/client/googleapis/batch/BatchRequest$RequestInfo",
            "<**>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/http/HttpRequestInitializer;)V
    .locals 2
    .param p1, "transport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "httpRequestInitializer"    # Lcom/google/api/client/http/HttpRequestInitializer;

    .prologue
    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Lcom/google/api/client/http/GenericUrl;

    const-string v1, "https://www.googleapis.com/batch"

    invoke-direct {v0, v1}, Lcom/google/api/client/http/GenericUrl;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->batchUrl:Lcom/google/api/client/http/GenericUrl;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    .line 121
    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/google/api/client/http/HttpTransport;->createRequestFactory()Lcom/google/api/client/http/HttpRequestFactory;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestFactory:Lcom/google/api/client/http/HttpRequestFactory;

    .line 124
    return-void

    .line 121
    :cond_0
    invoke-virtual {p1, p2}, Lcom/google/api/client/http/HttpTransport;->createRequestFactory(Lcom/google/api/client/http/HttpRequestInitializer;)Lcom/google/api/client/http/HttpRequestFactory;

    move-result-object v0

    goto :goto_0
.end method

.method private sleep(J)V
    .locals 1
    .param p1, "millis"    # J

    .prologue
    .line 245
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 249
    :goto_0
    return-void

    .line 246
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public execute()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 187
    iget-object v12, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_1

    const/4 v12, 0x1

    :goto_0
    invoke-static {v12}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 188
    iget-object v12, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestFactory:Lcom/google/api/client/http/HttpRequestFactory;

    iget-object v13, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->batchUrl:Lcom/google/api/client/http/GenericUrl;

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/google/api/client/http/HttpRequestFactory;->buildPostRequest(Lcom/google/api/client/http/GenericUrl;Lcom/google/api/client/http/HttpContent;)Lcom/google/api/client/http/HttpRequest;

    move-result-object v3

    .line 189
    .local v3, "batchRequest":Lcom/google/api/client/http/HttpRequest;
    invoke-virtual {v3}, Lcom/google/api/client/http/HttpRequest;->getInterceptor()Lcom/google/api/client/http/HttpExecuteInterceptor;

    move-result-object v7

    .line 190
    .local v7, "originalInterceptor":Lcom/google/api/client/http/HttpExecuteInterceptor;
    new-instance v12, Lcom/google/api/client/googleapis/batch/BatchRequest$BatchInterceptor;

    invoke-direct {v12, p0, v7}, Lcom/google/api/client/googleapis/batch/BatchRequest$BatchInterceptor;-><init>(Lcom/google/api/client/googleapis/batch/BatchRequest;Lcom/google/api/client/http/HttpExecuteInterceptor;)V

    invoke-virtual {v3, v12}, Lcom/google/api/client/http/HttpRequest;->setInterceptor(Lcom/google/api/client/http/HttpExecuteInterceptor;)Lcom/google/api/client/http/HttpRequest;

    .line 191
    invoke-virtual {v3}, Lcom/google/api/client/http/HttpRequest;->getNumberOfRetries()I

    move-result v9

    .line 192
    .local v9, "retriesRemaining":I
    invoke-virtual {v3}, Lcom/google/api/client/http/HttpRequest;->getBackOffPolicy()Lcom/google/api/client/http/BackOffPolicy;

    move-result-object v0

    .line 194
    .local v0, "backOffPolicy":Lcom/google/api/client/http/BackOffPolicy;
    if-eqz v0, :cond_0

    .line 196
    invoke-interface {v0}, Lcom/google/api/client/http/BackOffPolicy;->reset()V

    .line 200
    :cond_0
    if-lez v9, :cond_2

    const/4 v10, 0x1

    .line 201
    .local v10, "retryAllowed":Z
    :goto_1
    new-instance v12, Lcom/google/api/client/googleapis/batch/MultipartMixedContent;

    iget-object v13, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    const-string v14, "__END_OF_PART__"

    invoke-direct {v12, v13, v14}, Lcom/google/api/client/googleapis/batch/MultipartMixedContent;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Lcom/google/api/client/http/HttpRequest;->setContent(Lcom/google/api/client/http/HttpContent;)Lcom/google/api/client/http/HttpRequest;

    .line 202
    invoke-virtual {v3}, Lcom/google/api/client/http/HttpRequest;->execute()Lcom/google/api/client/http/HttpResponse;

    move-result-object v8

    .line 206
    .local v8, "response":Lcom/google/api/client/http/HttpResponse;
    :try_start_0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "--"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v8}, Lcom/google/api/client/http/HttpResponse;->getMediaType()Lcom/google/api/client/http/HttpMediaType;

    move-result-object v13

    const-string v14, "boundary"

    invoke-virtual {v13, v14}, Lcom/google/api/client/http/HttpMediaType;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 209
    .local v5, "boundary":Ljava/lang/String;
    invoke-virtual {v8}, Lcom/google/api/client/http/HttpResponse;->getContent()Ljava/io/InputStream;

    move-result-object v6

    .line 210
    .local v6, "contentStream":Ljava/io/InputStream;
    new-instance v4, Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;

    iget-object v12, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    invoke-direct {v4, v6, v5, v12, v10}, Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;-><init>(Ljava/io/InputStream;Ljava/lang/String;Ljava/util/List;Z)V

    .line 213
    .local v4, "batchResponse":Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;
    :goto_2
    iget-boolean v12, v4, Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;->hasNext:Z

    if-eqz v12, :cond_3

    .line 214
    invoke-virtual {v4}, Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;->parseNextResponse()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 217
    .end local v4    # "batchResponse":Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v6    # "contentStream":Ljava/io/InputStream;
    :catchall_0
    move-exception v12

    invoke-virtual {v8}, Lcom/google/api/client/http/HttpResponse;->disconnect()V

    throw v12

    .line 187
    .end local v0    # "backOffPolicy":Lcom/google/api/client/http/BackOffPolicy;
    .end local v3    # "batchRequest":Lcom/google/api/client/http/HttpRequest;
    .end local v7    # "originalInterceptor":Lcom/google/api/client/http/HttpExecuteInterceptor;
    .end local v8    # "response":Lcom/google/api/client/http/HttpResponse;
    .end local v9    # "retriesRemaining":I
    .end local v10    # "retryAllowed":Z
    :cond_1
    const/4 v12, 0x0

    goto :goto_0

    .line 200
    .restart local v0    # "backOffPolicy":Lcom/google/api/client/http/BackOffPolicy;
    .restart local v3    # "batchRequest":Lcom/google/api/client/http/HttpRequest;
    .restart local v7    # "originalInterceptor":Lcom/google/api/client/http/HttpExecuteInterceptor;
    .restart local v9    # "retriesRemaining":I
    :cond_2
    const/4 v10, 0x0

    goto :goto_1

    .line 217
    .restart local v4    # "batchResponse":Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v6    # "contentStream":Ljava/io/InputStream;
    .restart local v8    # "response":Lcom/google/api/client/http/HttpResponse;
    .restart local v10    # "retryAllowed":Z
    :cond_3
    invoke-virtual {v8}, Lcom/google/api/client/http/HttpResponse;->disconnect()V

    .line 220
    iget-object v11, v4, Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;->unsuccessfulRequestInfos:Ljava/util/List;

    .line 221
    .local v11, "unsuccessfulRequestInfos":Ljava/util/List;, "Ljava/util/List<Lcom/google/api/client/googleapis/batch/BatchRequest$RequestInfo<**>;>;"
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    .line 222
    iput-object v11, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    .line 224
    iget-boolean v12, v4, Lcom/google/api/client/googleapis/batch/BatchUnparsedResponse;->backOffRequired:Z

    if-eqz v12, :cond_4

    if-eqz v0, :cond_4

    .line 225
    invoke-interface {v0}, Lcom/google/api/client/http/BackOffPolicy;->getNextBackOffMillis()J

    move-result-wide v1

    .line 226
    .local v1, "backOffTime":J
    const-wide/16 v12, -0x1

    cmp-long v12, v1, v12

    if-eqz v12, :cond_4

    .line 227
    invoke-direct {p0, v1, v2}, Lcom/google/api/client/googleapis/batch/BatchRequest;->sleep(J)V

    .line 233
    .end local v1    # "backOffTime":J
    :cond_4
    add-int/lit8 v9, v9, -0x1

    .line 234
    if-nez v10, :cond_0

    .line 235
    :cond_5
    iget-object v12, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->clear()V

    .line 236
    return-void
.end method

.method public getBatchUrl()Lcom/google/api/client/http/GenericUrl;
    .locals 1

    .prologue
    .line 137
    iget-object v0, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->batchUrl:Lcom/google/api/client/http/GenericUrl;

    return-object v0
.end method

.method public queue(Lcom/google/api/client/http/HttpRequest;Ljava/lang/Class;Ljava/lang/Class;Lcom/google/api/client/googleapis/batch/BatchCallback;)Lcom/google/api/client/googleapis/batch/BatchRequest;
    .locals 2
    .param p1, "httpRequest"    # Lcom/google/api/client/http/HttpRequest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "E:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/api/client/http/HttpRequest;",
            "Ljava/lang/Class",
            "<TT;>;",
            "Ljava/lang/Class",
            "<TE;>;",
            "Lcom/google/api/client/googleapis/batch/BatchCallback",
            "<TT;TE;>;)",
            "Lcom/google/api/client/googleapis/batch/BatchRequest;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 159
    .local p2, "dataClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p3, "errorClass":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .local p4, "callback":Lcom/google/api/client/googleapis/batch/BatchCallback;, "Lcom/google/api/client/googleapis/batch/BatchCallback<TT;TE;>;"
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    invoke-static {p4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-static {p3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    iget-object v0, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    new-instance v1, Lcom/google/api/client/googleapis/batch/BatchRequest$RequestInfo;

    invoke-direct {v1, p4, p2, p3, p1}, Lcom/google/api/client/googleapis/batch/BatchRequest$RequestInfo;-><init>(Lcom/google/api/client/googleapis/batch/BatchCallback;Ljava/lang/Class;Ljava/lang/Class;Lcom/google/api/client/http/HttpRequest;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    return-object p0
.end method

.method public setBatchUrl(Lcom/google/api/client/http/GenericUrl;)Lcom/google/api/client/googleapis/batch/BatchRequest;
    .locals 0
    .param p1, "batchUrl"    # Lcom/google/api/client/http/GenericUrl;

    .prologue
    .line 131
    iput-object p1, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->batchUrl:Lcom/google/api/client/http/GenericUrl;

    .line 132
    return-object p0
.end method

.method public size()I
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/google/api/client/googleapis/batch/BatchRequest;->requestInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
