.class public final Lcom/google/api/client/http/HttpRequest;
.super Ljava/lang/Object;
.source "HttpRequest.java"


# static fields
.field public static final USER_AGENT_SUFFIX:Ljava/lang/String; = "Google-HTTP-Java-Client/1.12.0-beta (gzip)"

.field public static final VERSION:Ljava/lang/String; = "1.12.0-beta"


# instance fields
.field private backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

.field private connectTimeout:I

.field private content:Lcom/google/api/client/http/HttpContent;

.field private contentLoggingLimit:I

.field private final contentTypeToParserMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/google/api/client/http/HttpParser;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private curlLoggingEnabled:Z

.field private enableGZipContent:Z

.field private followRedirects:Z

.field private headers:Lcom/google/api/client/http/HttpHeaders;

.field private interceptor:Lcom/google/api/client/http/HttpExecuteInterceptor;

.field private loggingEnabled:Z

.field private method:Lcom/google/api/client/http/HttpMethod;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private numRetries:I

.field private objectParser:Lcom/google/api/client/util/ObjectParser;

.field private readTimeout:I

.field private requestMethod:Ljava/lang/String;

.field private responseHeaders:Lcom/google/api/client/http/HttpHeaders;

.field private retryOnExecuteIOException:Z

.field private suppressUserAgentSuffix:Z

.field private throwExceptionOnExecuteError:Z

.field private final transport:Lcom/google/api/client/http/HttpTransport;

.field private unsuccessfulResponseHandler:Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;

.field private url:Lcom/google/api/client/http/GenericUrl;


# direct methods
.method constructor <init>(Lcom/google/api/client/http/HttpTransport;Ljava/lang/String;)V
    .locals 3
    .param p1, "transport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "requestMethod"    # Ljava/lang/String;

    .prologue
    const/16 v2, 0x4e20

    const/4 v1, 0x1

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Lcom/google/api/client/http/HttpHeaders;

    invoke-direct {v0}, Lcom/google/api/client/http/HttpHeaders;-><init>()V

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    .line 84
    new-instance v0, Lcom/google/api/client/http/HttpHeaders;

    invoke-direct {v0}, Lcom/google/api/client/http/HttpHeaders;-><init>()V

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->responseHeaders:Lcom/google/api/client/http/HttpHeaders;

    .line 91
    const/16 v0, 0xa

    iput v0, p0, Lcom/google/api/client/http/HttpRequest;->numRetries:I

    .line 113
    const/16 v0, 0x4000

    iput v0, p0, Lcom/google/api/client/http/HttpRequest;->contentLoggingLimit:I

    .line 116
    iput-boolean v1, p0, Lcom/google/api/client/http/HttpRequest;->loggingEnabled:Z

    .line 119
    iput-boolean v1, p0, Lcom/google/api/client/http/HttpRequest;->curlLoggingEnabled:Z

    .line 141
    iput v2, p0, Lcom/google/api/client/http/HttpRequest;->connectTimeout:I

    .line 147
    iput v2, p0, Lcom/google/api/client/http/HttpRequest;->readTimeout:I

    .line 153
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->contentTypeToParserMap:Ljava/util/Map;

    .line 166
    iput-boolean v1, p0, Lcom/google/api/client/http/HttpRequest;->followRedirects:Z

    .line 172
    iput-boolean v1, p0, Lcom/google/api/client/http/HttpRequest;->throwExceptionOnExecuteError:Z

    .line 178
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->retryOnExecuteIOException:Z

    .line 191
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    .line 192
    invoke-virtual {p0, p2}, Lcom/google/api/client/http/HttpRequest;->setRequestMethod(Ljava/lang/String;)Lcom/google/api/client/http/HttpRequest;

    .line 193
    return-void
.end method

.method public static normalizeMediaType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "mediaType"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 1123
    if-nez p0, :cond_1

    .line 1124
    const/4 p0, 0x0

    .line 1127
    .end local p0    # "mediaType":Ljava/lang/String;
    .local v0, "semicolon":I
    :cond_0
    :goto_0
    return-object p0

    .line 1126
    .end local v0    # "semicolon":I
    .restart local p0    # "mediaType":Ljava/lang/String;
    :cond_1
    const/16 v1, 0x3b

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1127
    .restart local v0    # "semicolon":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method

.method private sleep(J)V
    .locals 1
    .param p1, "millis"    # J

    .prologue
    .line 1104
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1108
    :goto_0
    return-void

    .line 1105
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public addParser(Lcom/google/api/client/http/HttpParser;)V
    .locals 2
    .param p1, "parser"    # Lcom/google/api/client/http/HttpParser;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 664
    invoke-interface {p1}, Lcom/google/api/client/http/HttpParser;->getContentType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/api/client/http/HttpRequest;->normalizeMediaType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 665
    .local v0, "contentType":Ljava/lang/String;
    iget-object v1, p0, Lcom/google/api/client/http/HttpRequest;->contentTypeToParserMap:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    return-void
.end method

.method public execute()Lcom/google/api/client/http/HttpResponse;
    .locals 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 835
    const/16 v30, 0x0

    .line 836
    .local v30, "retrySupported":Z
    move-object/from16 v0, p0

    iget v9, v0, Lcom/google/api/client/http/HttpRequest;->numRetries:I

    if-ltz v9, :cond_15

    const/4 v9, 0x1

    :goto_0
    invoke-static {v9}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 837
    move-object/from16 v0, p0

    iget v0, v0, Lcom/google/api/client/http/HttpRequest;->numRetries:I

    move/from16 v29, v0

    .line 838
    .local v29, "retriesRemaining":I
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    if-eqz v9, :cond_0

    .line 840
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    invoke-interface {v9}, Lcom/google/api/client/http/BackOffPolicy;->reset()V

    .line 842
    :cond_0
    const/16 v25, 0x0

    .line 845
    .local v25, "response":Lcom/google/api/client/http/HttpResponse;
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    invoke-static {v9}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->url:Lcom/google/api/client/http/GenericUrl;

    invoke-static {v9}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 850
    :cond_1
    if-eqz v25, :cond_2

    .line 851
    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->ignore()V

    .line 854
    :cond_2
    const/16 v25, 0x0

    .line 855
    const/16 v16, 0x0

    .line 858
    .local v16, "executeException":Ljava/io/IOException;
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->interceptor:Lcom/google/api/client/http/HttpExecuteInterceptor;

    if-eqz v9, :cond_3

    .line 859
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->interceptor:Lcom/google/api/client/http/HttpExecuteInterceptor;

    move-object/from16 v0, p0

    invoke-interface {v9, v0}, Lcom/google/api/client/http/HttpExecuteInterceptor;->intercept(Lcom/google/api/client/http/HttpRequest;)V

    .line 862
    :cond_3
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->url:Lcom/google/api/client/http/GenericUrl;

    invoke-virtual {v9}, Lcom/google/api/client/http/GenericUrl;->build()Ljava/lang/String;

    move-result-object v32

    .line 864
    .local v32, "urlString":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "DELETE"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    .line 865
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpTransport;->buildDeleteRequest(Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .line 879
    .local v21, "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    :goto_1
    sget-object v20, Lcom/google/api/client/http/HttpTransport;->LOGGER:Ljava/util/logging/Logger;

    .line 880
    .local v20, "logger":Ljava/util/logging/Logger;
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->loggingEnabled:Z

    if-eqz v9, :cond_1c

    sget-object v9, Ljava/util/logging/Level;->CONFIG:Ljava/util/logging/Level;

    move-object/from16 v0, v20

    invoke-virtual {v0, v9}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v9

    if-eqz v9, :cond_1c

    const/16 v19, 0x1

    .line 881
    .local v19, "loggable":Z
    :goto_2
    const/16 v18, 0x0

    .line 882
    .local v18, "logbuf":Ljava/lang/StringBuilder;
    const/4 v13, 0x0

    .line 884
    .local v13, "curlbuf":Ljava/lang/StringBuilder;
    if-eqz v19, :cond_4

    .line 885
    new-instance v18, Ljava/lang/StringBuilder;

    .end local v18    # "logbuf":Ljava/lang/StringBuilder;
    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuilder;-><init>()V

    .line 886
    .restart local v18    # "logbuf":Ljava/lang/StringBuilder;
    const-string v9, "-------------- REQUEST  --------------"

    move-object/from16 v0, v18

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v33, Lcom/google/api/client/util/StringUtils;->LINE_SEPARATOR:Ljava/lang/String;

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 887
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v33, 0x20

    move/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v33, Lcom/google/api/client/util/StringUtils;->LINE_SEPARATOR:Ljava/lang/String;

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 891
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->curlLoggingEnabled:Z

    if-eqz v9, :cond_4

    .line 892
    new-instance v13, Ljava/lang/StringBuilder;

    .end local v13    # "curlbuf":Ljava/lang/StringBuilder;
    const-string v9, "curl -v --compressed"

    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 893
    .restart local v13    # "curlbuf":Ljava/lang/StringBuilder;
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "GET"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 894
    const-string v9, " -X "

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    move-object/from16 v33, v0

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 899
    :cond_4
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    invoke-virtual {v9}, Lcom/google/api/client/http/HttpHeaders;->getUserAgent()Ljava/lang/String;

    move-result-object v23

    .line 900
    .local v23, "originalUserAgent":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->suppressUserAgentSuffix:Z

    if-nez v9, :cond_5

    .line 901
    if-nez v23, :cond_1d

    .line 902
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    const-string v33, "Google-HTTP-Java-Client/1.12.0-beta (gzip)"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpHeaders;->setUserAgent(Ljava/lang/String;)V

    .line 908
    :cond_5
    :goto_3
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    invoke-static {v9, v0, v13, v1, v2}, Lcom/google/api/client/http/HttpHeaders;->serializeHeaders(Lcom/google/api/client/http/HttpHeaders;Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/util/logging/Logger;Lcom/google/api/client/http/LowLevelHttpRequest;)V

    .line 909
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->suppressUserAgentSuffix:Z

    if-nez v9, :cond_6

    .line 911
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    move-object/from16 v0, v23

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpHeaders;->setUserAgent(Ljava/lang/String;)V

    .line 915
    :cond_6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/google/api/client/http/HttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    .line 916
    .local v4, "content":Lcom/google/api/client/http/HttpContent;
    if-eqz v4, :cond_29

    .line 917
    invoke-interface {v4}, Lcom/google/api/client/http/HttpContent;->getEncoding()Ljava/lang/String;

    move-result-object v6

    .line 918
    .local v6, "contentEncoding":Ljava/lang/String;
    invoke-interface {v4}, Lcom/google/api/client/http/HttpContent;->getLength()J

    move-result-wide v7

    .line 919
    .local v7, "contentLength":J
    invoke-interface {v4}, Lcom/google/api/client/http/HttpContent;->getType()Ljava/lang/String;

    move-result-object v5

    .line 921
    .local v5, "contentType":Ljava/lang/String;
    if-eqz v19, :cond_28

    .line 922
    new-instance v3, Lcom/google/api/client/http/LogContent;

    move-object/from16 v0, p0

    iget v9, v0, Lcom/google/api/client/http/HttpRequest;->contentLoggingLimit:I

    invoke-direct/range {v3 .. v9}, Lcom/google/api/client/http/LogContent;-><init>(Lcom/google/api/client/http/HttpContent;Ljava/lang/String;Ljava/lang/String;JI)V

    .line 926
    .end local v4    # "content":Lcom/google/api/client/http/HttpContent;
    .local v3, "content":Lcom/google/api/client/http/HttpContent;
    :goto_4
    invoke-interface {v3}, Lcom/google/api/client/http/HttpContent;->getEncoding()Ljava/lang/String;

    move-result-object v31

    .line 927
    .local v31, "underlyingEncoding":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->enableGZipContent:Z

    if-eqz v9, :cond_7

    .line 928
    new-instance v4, Lcom/google/api/client/http/GZipContent;

    invoke-direct {v4, v3, v5}, Lcom/google/api/client/http/GZipContent;-><init>(Lcom/google/api/client/http/HttpContent;Ljava/lang/String;)V

    .line 929
    .end local v3    # "content":Lcom/google/api/client/http/HttpContent;
    .restart local v4    # "content":Lcom/google/api/client/http/HttpContent;
    invoke-interface {v4}, Lcom/google/api/client/http/HttpContent;->getEncoding()Ljava/lang/String;

    move-result-object v6

    .line 930
    invoke-interface {v4}, Lcom/google/api/client/http/HttpContent;->getLength()J

    move-result-wide v7

    move-object v3, v4

    .line 933
    .end local v4    # "content":Lcom/google/api/client/http/HttpContent;
    .restart local v3    # "content":Lcom/google/api/client/http/HttpContent;
    :cond_7
    if-eqz v19, :cond_a

    .line 934
    if-eqz v5, :cond_8

    .line 935
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, "Content-Type: "

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    .line 936
    .local v17, "header":Ljava/lang/String;
    move-object/from16 v0, v18

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v33, Lcom/google/api/client/util/StringUtils;->LINE_SEPARATOR:Ljava/lang/String;

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 937
    if-eqz v13, :cond_8

    .line 938
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, " -H \'"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, v17

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v33, "\'"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 941
    .end local v17    # "header":Ljava/lang/String;
    :cond_8
    if-eqz v31, :cond_9

    .line 943
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, "Content-Encoding: "

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, v31

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    .line 944
    .restart local v17    # "header":Ljava/lang/String;
    move-object/from16 v0, v18

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v33, Lcom/google/api/client/util/StringUtils;->LINE_SEPARATOR:Ljava/lang/String;

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 945
    if-eqz v13, :cond_9

    .line 946
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, " -H \'"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v0, v17

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v33, "\'"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 949
    .end local v17    # "header":Ljava/lang/String;
    :cond_9
    const-wide/16 v33, 0x0

    cmp-long v9, v7, v33

    if-ltz v9, :cond_a

    .line 950
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, "Content-Length: "

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    .line 951
    .restart local v17    # "header":Ljava/lang/String;
    move-object/from16 v0, v18

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v33, Lcom/google/api/client/util/StringUtils;->LINE_SEPARATOR:Ljava/lang/String;

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 955
    .end local v17    # "header":Ljava/lang/String;
    :cond_a
    if-eqz v13, :cond_b

    .line 956
    const-string v9, " -d \'@-\'"

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 958
    :cond_b
    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Lcom/google/api/client/http/LowLevelHttpRequest;->setContent(Lcom/google/api/client/http/HttpContent;)V

    .line 961
    .end local v5    # "contentType":Ljava/lang/String;
    .end local v6    # "contentEncoding":Ljava/lang/String;
    .end local v7    # "contentLength":J
    .end local v31    # "underlyingEncoding":Ljava/lang/String;
    :goto_5
    if-eqz v19, :cond_d

    .line 962
    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v0, v20

    invoke-virtual {v0, v9}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 963
    if-eqz v13, :cond_d

    .line 964
    const-string v9, " -- "

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 965
    move-object/from16 v0, v32

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 966
    if-eqz v3, :cond_c

    .line 967
    const-string v9, " << $$$"

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 969
    :cond_c
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v0, v20

    invoke-virtual {v0, v9}, Ljava/util/logging/Logger;->config(Ljava/lang/String;)V

    .line 975
    :cond_d
    if-lez v29, :cond_1e

    if-eqz v3, :cond_e

    invoke-interface {v3}, Lcom/google/api/client/http/HttpContent;->retrySupported()Z

    move-result v9

    if-eqz v9, :cond_1e

    :cond_e
    const/16 v30, 0x1

    .line 978
    :goto_6
    move-object/from16 v0, p0

    iget v9, v0, Lcom/google/api/client/http/HttpRequest;->connectTimeout:I

    move-object/from16 v0, p0

    iget v0, v0, Lcom/google/api/client/http/HttpRequest;->readTimeout:I

    move/from16 v33, v0

    move-object/from16 v0, v21

    move/from16 v1, v33

    invoke-virtual {v0, v9, v1}, Lcom/google/api/client/http/LowLevelHttpRequest;->setTimeout(II)V

    .line 980
    :try_start_0
    invoke-virtual/range {v21 .. v21}, Lcom/google/api/client/http/LowLevelHttpRequest;->execute()Lcom/google/api/client/http/LowLevelHttpResponse;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v22

    .line 982
    .local v22, "lowLevelHttpResponse":Lcom/google/api/client/http/LowLevelHttpResponse;
    const/16 v27, 0x0

    .line 984
    .local v27, "responseConstructed":Z
    :try_start_1
    new-instance v26, Lcom/google/api/client/http/HttpResponse;

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    move-object/from16 v2, v22

    invoke-direct {v0, v1, v2}, Lcom/google/api/client/http/HttpResponse;-><init>(Lcom/google/api/client/http/HttpRequest;Lcom/google/api/client/http/LowLevelHttpResponse;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 985
    .end local v25    # "response":Lcom/google/api/client/http/HttpResponse;
    .local v26, "response":Lcom/google/api/client/http/HttpResponse;
    const/16 v27, 0x1

    .line 987
    if-nez v27, :cond_f

    .line 988
    :try_start_2
    invoke-virtual/range {v22 .. v22}, Lcom/google/api/client/http/LowLevelHttpResponse;->getContent()Ljava/io/InputStream;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :cond_f
    move-object/from16 v25, v26

    .line 1002
    .end local v22    # "lowLevelHttpResponse":Lcom/google/api/client/http/LowLevelHttpResponse;
    .end local v26    # "response":Lcom/google/api/client/http/HttpResponse;
    .end local v27    # "responseConstructed":Z
    .restart local v25    # "response":Lcom/google/api/client/http/HttpResponse;
    :goto_7
    const/16 v28, 0x0

    .line 1004
    .local v28, "responseProcessed":Z
    if-eqz v25, :cond_23

    :try_start_3
    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->isSuccessStatusCode()Z

    move-result v9

    if-nez v9, :cond_23

    .line 1005
    const/4 v15, 0x0

    .line 1006
    .local v15, "errorHandled":Z
    const/16 v24, 0x0

    .line 1007
    .local v24, "redirectRequest":Z
    const/4 v10, 0x0

    .line 1008
    .local v10, "backOffRetry":Z
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->unsuccessfulResponseHandler:Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;

    if-eqz v9, :cond_10

    .line 1012
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->unsuccessfulResponseHandler:Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;

    move-object/from16 v0, p0

    move-object/from16 v1, v25

    move/from16 v2, v30

    invoke-interface {v9, v0, v1, v2}, Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;->handleResponse(Lcom/google/api/client/http/HttpRequest;Lcom/google/api/client/http/HttpResponse;Z)Z

    move-result v15

    .line 1015
    :cond_10
    if-nez v15, :cond_11

    .line 1016
    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->getStatusCode()I

    move-result v9

    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->getHeaders()Lcom/google/api/client/http/HttpHeaders;

    move-result-object v33

    move-object/from16 v0, p0

    move-object/from16 v1, v33

    invoke-virtual {v0, v9, v1}, Lcom/google/api/client/http/HttpRequest;->handleRedirect(ILcom/google/api/client/http/HttpHeaders;)Z

    move-result v9

    if-eqz v9, :cond_21

    .line 1018
    const/16 v24, 0x1

    .line 1034
    :cond_11
    :goto_8
    if-nez v15, :cond_12

    if-nez v24, :cond_12

    if-eqz v10, :cond_22

    :cond_12
    const/4 v9, 0x1

    :goto_9
    and-int v30, v30, v9

    .line 1036
    if-eqz v30, :cond_13

    .line 1037
    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->ignore()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1045
    .end local v10    # "backOffRetry":Z
    .end local v15    # "errorHandled":Z
    .end local v24    # "redirectRequest":Z
    :cond_13
    :goto_a
    add-int/lit8 v29, v29, -0x1

    .line 1047
    const/16 v28, 0x1

    .line 1049
    if-eqz v25, :cond_14

    if-nez v28, :cond_14

    .line 1050
    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->disconnect()V

    .line 1053
    :cond_14
    if-nez v30, :cond_1

    .line 1055
    if-nez v25, :cond_26

    .line 1057
    throw v16

    .line 836
    .end local v3    # "content":Lcom/google/api/client/http/HttpContent;
    .end local v13    # "curlbuf":Ljava/lang/StringBuilder;
    .end local v16    # "executeException":Ljava/io/IOException;
    .end local v18    # "logbuf":Ljava/lang/StringBuilder;
    .end local v19    # "loggable":Z
    .end local v20    # "logger":Ljava/util/logging/Logger;
    .end local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    .end local v23    # "originalUserAgent":Ljava/lang/String;
    .end local v25    # "response":Lcom/google/api/client/http/HttpResponse;
    .end local v28    # "responseProcessed":Z
    .end local v29    # "retriesRemaining":I
    .end local v32    # "urlString":Ljava/lang/String;
    :cond_15
    const/4 v9, 0x0

    goto/16 :goto_0

    .line 866
    .restart local v16    # "executeException":Ljava/io/IOException;
    .restart local v25    # "response":Lcom/google/api/client/http/HttpResponse;
    .restart local v29    # "retriesRemaining":I
    .restart local v32    # "urlString":Ljava/lang/String;
    :cond_16
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "GET"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    .line 867
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpTransport;->buildGetRequest(Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .restart local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    goto/16 :goto_1

    .line 868
    .end local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    :cond_17
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "HEAD"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_18

    .line 869
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpTransport;->buildHeadRequest(Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .restart local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    goto/16 :goto_1

    .line 870
    .end local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    :cond_18
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "PATCH"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_19

    .line 871
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpTransport;->buildPatchRequest(Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .restart local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    goto/16 :goto_1

    .line 872
    .end local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    :cond_19
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "POST"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1a

    .line 873
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpTransport;->buildPostRequest(Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .restart local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    goto/16 :goto_1

    .line 874
    .end local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    :cond_1a
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    const-string v33, "PUT"

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1b

    .line 875
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, v32

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpTransport;->buildPutRequest(Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .restart local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    goto/16 :goto_1

    .line 877
    .end local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    :cond_1b
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    move-object/from16 v33, v0

    move-object/from16 v0, v33

    move-object/from16 v1, v32

    invoke-virtual {v9, v0, v1}, Lcom/google/api/client/http/HttpTransport;->buildRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/google/api/client/http/LowLevelHttpRequest;

    move-result-object v21

    .restart local v21    # "lowLevelHttpRequest":Lcom/google/api/client/http/LowLevelHttpRequest;
    goto/16 :goto_1

    .line 880
    .restart local v20    # "logger":Ljava/util/logging/Logger;
    :cond_1c
    const/16 v19, 0x0

    goto/16 :goto_2

    .line 904
    .restart local v13    # "curlbuf":Ljava/lang/StringBuilder;
    .restart local v18    # "logbuf":Ljava/lang/StringBuilder;
    .restart local v19    # "loggable":Z
    .restart local v23    # "originalUserAgent":Ljava/lang/String;
    :cond_1d
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    new-instance v33, Ljava/lang/StringBuilder;

    invoke-direct/range {v33 .. v33}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v33

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v33

    const-string v34, " "

    invoke-virtual/range {v33 .. v34}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v33

    const-string v34, "Google-HTTP-Java-Client/1.12.0-beta (gzip)"

    invoke-virtual/range {v33 .. v34}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v33

    invoke-virtual/range {v33 .. v33}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v33

    move-object/from16 v0, v33

    invoke-virtual {v9, v0}, Lcom/google/api/client/http/HttpHeaders;->setUserAgent(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 975
    .restart local v3    # "content":Lcom/google/api/client/http/HttpContent;
    :cond_1e
    const/16 v30, 0x0

    goto/16 :goto_6

    .line 987
    .restart local v22    # "lowLevelHttpResponse":Lcom/google/api/client/http/LowLevelHttpResponse;
    .restart local v27    # "responseConstructed":Z
    :catchall_0
    move-exception v9

    if-nez v27, :cond_1f

    .line 988
    :try_start_4
    invoke-virtual/range {v22 .. v22}, Lcom/google/api/client/http/LowLevelHttpResponse;->getContent()Ljava/io/InputStream;

    move-result-object v33

    invoke-virtual/range {v33 .. v33}, Ljava/io/InputStream;->close()V

    :cond_1f
    throw v9
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 991
    .end local v22    # "lowLevelHttpResponse":Lcom/google/api/client/http/LowLevelHttpResponse;
    .end local v27    # "responseConstructed":Z
    :catch_0
    move-exception v14

    .line 992
    .local v14, "e":Ljava/io/IOException;
    :goto_b
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->retryOnExecuteIOException:Z

    if-nez v9, :cond_20

    .line 993
    throw v14

    .line 996
    :cond_20
    move-object/from16 v16, v14

    .line 997
    sget-object v9, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v33, "exception thrown while executing request"

    move-object/from16 v0, v20

    move-object/from16 v1, v33

    invoke-virtual {v0, v9, v1, v14}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_7

    .line 1019
    .end local v14    # "e":Ljava/io/IOException;
    .restart local v10    # "backOffRetry":Z
    .restart local v15    # "errorHandled":Z
    .restart local v24    # "redirectRequest":Z
    .restart local v28    # "responseProcessed":Z
    :cond_21
    if-eqz v30, :cond_11

    :try_start_5
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    if-eqz v9, :cond_11

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->getStatusCode()I

    move-result v33

    move/from16 v0, v33

    invoke-interface {v9, v0}, Lcom/google/api/client/http/BackOffPolicy;->isBackOffRequired(I)Z

    move-result v9

    if-eqz v9, :cond_11

    .line 1024
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    invoke-interface {v9}, Lcom/google/api/client/http/BackOffPolicy;->getNextBackOffMillis()J

    move-result-wide v11

    .line 1025
    .local v11, "backOffTime":J
    const-wide/16 v33, -0x1

    cmp-long v9, v11, v33

    if-eqz v9, :cond_11

    .line 1026
    move-object/from16 v0, p0

    invoke-direct {v0, v11, v12}, Lcom/google/api/client/http/HttpRequest;->sleep(J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1027
    const/4 v10, 0x1

    goto/16 :goto_8

    .line 1034
    .end local v11    # "backOffTime":J
    :cond_22
    const/4 v9, 0x0

    goto/16 :goto_9

    .line 1041
    .end local v10    # "backOffRetry":Z
    .end local v15    # "errorHandled":Z
    .end local v24    # "redirectRequest":Z
    :cond_23
    if-nez v25, :cond_24

    const/4 v9, 0x1

    :goto_c
    and-int v30, v30, v9

    goto/16 :goto_a

    :cond_24
    const/4 v9, 0x0

    goto :goto_c

    .line 1049
    :catchall_1
    move-exception v9

    if-eqz v25, :cond_25

    if-nez v28, :cond_25

    .line 1050
    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->disconnect()V

    :cond_25
    throw v9

    .line 1060
    :cond_26
    move-object/from16 v0, p0

    iget-boolean v9, v0, Lcom/google/api/client/http/HttpRequest;->throwExceptionOnExecuteError:Z

    if-eqz v9, :cond_27

    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->isSuccessStatusCode()Z

    move-result v9

    if-nez v9, :cond_27

    .line 1062
    :try_start_6
    new-instance v9, Lcom/google/api/client/http/HttpResponseException;

    move-object/from16 v0, v25

    invoke-direct {v9, v0}, Lcom/google/api/client/http/HttpResponseException;-><init>(Lcom/google/api/client/http/HttpResponse;)V

    throw v9
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1064
    :catchall_2
    move-exception v9

    invoke-virtual/range {v25 .. v25}, Lcom/google/api/client/http/HttpResponse;->disconnect()V

    throw v9

    .line 1067
    :cond_27
    return-object v25

    .line 991
    .end local v25    # "response":Lcom/google/api/client/http/HttpResponse;
    .end local v28    # "responseProcessed":Z
    .restart local v22    # "lowLevelHttpResponse":Lcom/google/api/client/http/LowLevelHttpResponse;
    .restart local v26    # "response":Lcom/google/api/client/http/HttpResponse;
    .restart local v27    # "responseConstructed":Z
    :catch_1
    move-exception v14

    move-object/from16 v25, v26

    .end local v26    # "response":Lcom/google/api/client/http/HttpResponse;
    .restart local v25    # "response":Lcom/google/api/client/http/HttpResponse;
    goto :goto_b

    .end local v3    # "content":Lcom/google/api/client/http/HttpContent;
    .end local v22    # "lowLevelHttpResponse":Lcom/google/api/client/http/LowLevelHttpResponse;
    .end local v27    # "responseConstructed":Z
    .restart local v4    # "content":Lcom/google/api/client/http/HttpContent;
    .restart local v5    # "contentType":Ljava/lang/String;
    .restart local v6    # "contentEncoding":Ljava/lang/String;
    .restart local v7    # "contentLength":J
    :cond_28
    move-object v3, v4

    .end local v4    # "content":Lcom/google/api/client/http/HttpContent;
    .restart local v3    # "content":Lcom/google/api/client/http/HttpContent;
    goto/16 :goto_4

    .end local v3    # "content":Lcom/google/api/client/http/HttpContent;
    .end local v5    # "contentType":Ljava/lang/String;
    .end local v6    # "contentEncoding":Ljava/lang/String;
    .end local v7    # "contentLength":J
    .restart local v4    # "content":Lcom/google/api/client/http/HttpContent;
    :cond_29
    move-object v3, v4

    .end local v4    # "content":Lcom/google/api/client/http/HttpContent;
    .restart local v3    # "content":Lcom/google/api/client/http/HttpContent;
    goto/16 :goto_5
.end method

.method public getBackOffPolicy()Lcom/google/api/client/http/BackOffPolicy;
    .locals 1

    .prologue
    .line 349
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    return-object v0
.end method

.method public getConnectTimeout()I
    .locals 1

    .prologue
    .line 474
    iget v0, p0, Lcom/google/api/client/http/HttpRequest;->connectTimeout:I

    return v0
.end method

.method public getContent()Lcom/google/api/client/http/HttpContent;
    .locals 1

    .prologue
    .line 292
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    return-object v0
.end method

.method public getContentLoggingLimit()I
    .locals 1

    .prologue
    .line 385
    iget v0, p0, Lcom/google/api/client/http/HttpRequest;->contentLoggingLimit:I

    return v0
.end method

.method public getEnableGZipContent()Z
    .locals 1

    .prologue
    .line 311
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->enableGZipContent:Z

    return v0
.end method

.method public getFollowRedirects()Z
    .locals 1

    .prologue
    .line 713
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->followRedirects:Z

    return v0
.end method

.method public getHeaders()Lcom/google/api/client/http/HttpHeaders;
    .locals 1

    .prologue
    .line 525
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    return-object v0
.end method

.method public getInterceptor()Lcom/google/api/client/http/HttpExecuteInterceptor;
    .locals 1

    .prologue
    .line 586
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->interceptor:Lcom/google/api/client/http/HttpExecuteInterceptor;

    return-object v0
.end method

.method public getMethod()Lcom/google/api/client/http/HttpMethod;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 213
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    return-object v0
.end method

.method public getNumberOfRetries()I
    .locals 1

    .prologue
    .line 628
    iget v0, p0, Lcom/google/api/client/http/HttpRequest;->numRetries:I

    return v0
.end method

.method public final getParser(Ljava/lang/String;)Lcom/google/api/client/http/HttpParser;
    .locals 1
    .param p1, "contentType"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 694
    invoke-static {p1}, Lcom/google/api/client/http/HttpRequest;->normalizeMediaType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 695
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->contentTypeToParserMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/http/HttpParser;

    return-object v0
.end method

.method public final getParser()Lcom/google/api/client/util/ObjectParser;
    .locals 1

    .prologue
    .line 704
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->objectParser:Lcom/google/api/client/util/ObjectParser;

    return-object v0
.end method

.method public getReadTimeout()I
    .locals 1

    .prologue
    .line 504
    iget v0, p0, Lcom/google/api/client/http/HttpRequest;->readTimeout:I

    return v0
.end method

.method public getRequestMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 233
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    return-object v0
.end method

.method public getResponseHeaders()Lcom/google/api/client/http/HttpHeaders;
    .locals 1

    .prologue
    .line 548
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->responseHeaders:Lcom/google/api/client/http/HttpHeaders;

    return-object v0
.end method

.method public getRetryOnExecuteIOException()Z
    .locals 1

    .prologue
    .line 762
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->retryOnExecuteIOException:Z

    return v0
.end method

.method public getSuppressUserAgentSuffix()Z
    .locals 1

    .prologue
    .line 786
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->suppressUserAgentSuffix:Z

    return v0
.end method

.method public getThrowExceptionOnExecuteError()Z
    .locals 1

    .prologue
    .line 737
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->throwExceptionOnExecuteError:Z

    return v0
.end method

.method public getTransport()Lcom/google/api/client/http/HttpTransport;
    .locals 1

    .prologue
    .line 201
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->transport:Lcom/google/api/client/http/HttpTransport;

    return-object v0
.end method

.method public getUnsuccessfulResponseHandler()Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;
    .locals 1

    .prologue
    .line 606
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->unsuccessfulResponseHandler:Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;

    return-object v0
.end method

.method public getUrl()Lcom/google/api/client/http/GenericUrl;
    .locals 1

    .prologue
    .line 273
    iget-object v0, p0, Lcom/google/api/client/http/HttpRequest;->url:Lcom/google/api/client/http/GenericUrl;

    return-object v0
.end method

.method public handleRedirect(ILcom/google/api/client/http/HttpHeaders;)Z
    .locals 2
    .param p1, "statusCode"    # I
    .param p2, "headers"    # Lcom/google/api/client/http/HttpHeaders;

    .prologue
    .line 1082
    invoke-virtual {p2}, Lcom/google/api/client/http/HttpHeaders;->getLocation()Ljava/lang/String;

    move-result-object v0

    .line 1083
    .local v0, "redirectLocation":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/google/api/client/http/HttpRequest;->getFollowRedirects()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcom/google/api/client/http/HttpStatusCodes;->isRedirect(I)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 1085
    new-instance v1, Lcom/google/api/client/http/GenericUrl;

    invoke-direct {v1, v0}, Lcom/google/api/client/http/GenericUrl;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/google/api/client/http/HttpRequest;->setUrl(Lcom/google/api/client/http/GenericUrl;)Lcom/google/api/client/http/HttpRequest;

    .line 1087
    const/16 v1, 0x12f

    if-ne p1, v1, :cond_0

    .line 1088
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Lcom/google/api/client/http/HttpRequest;->setRequestMethod(Ljava/lang/String;)Lcom/google/api/client/http/HttpRequest;

    .line 1090
    :cond_0
    const/4 v1, 0x1

    .line 1092
    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public isCurlLoggingEnabled()Z
    .locals 1

    .prologue
    .line 450
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->curlLoggingEnabled:Z

    return v0
.end method

.method public isLoggingEnabled()Z
    .locals 1

    .prologue
    .line 427
    iget-boolean v0, p0, Lcom/google/api/client/http/HttpRequest;->loggingEnabled:Z

    return v0
.end method

.method public setBackOffPolicy(Lcom/google/api/client/http/BackOffPolicy;)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "backOffPolicy"    # Lcom/google/api/client/http/BackOffPolicy;

    .prologue
    .line 358
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->backOffPolicy:Lcom/google/api/client/http/BackOffPolicy;

    .line 359
    return-object p0
.end method

.method public setConnectTimeout(I)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "connectTimeout"    # I

    .prologue
    .line 488
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 489
    iput p1, p0, Lcom/google/api/client/http/HttpRequest;->connectTimeout:I

    .line 490
    return-object p0

    .line 488
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setContent(Lcom/google/api/client/http/HttpContent;)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "content"    # Lcom/google/api/client/http/HttpContent;

    .prologue
    .line 301
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->content:Lcom/google/api/client/http/HttpContent;

    .line 302
    return-object p0
.end method

.method public setContentLoggingLimit(I)Lcom/google/api/client/http/HttpRequest;
    .locals 2
    .param p1, "contentLoggingLimit"    # I

    .prologue
    .line 411
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    const-string v1, "The content logging limit must be non-negative."

    invoke-static {v0, v1}, Lcom/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 413
    iput p1, p0, Lcom/google/api/client/http/HttpRequest;->contentLoggingLimit:I

    .line 414
    return-object p0

    .line 411
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setCurlLoggingEnabled(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "curlLoggingEnabled"    # Z

    .prologue
    .line 463
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->curlLoggingEnabled:Z

    .line 464
    return-object p0
.end method

.method public setEnableGZipContent(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "enableGZipContent"    # Z

    .prologue
    .line 339
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->enableGZipContent:Z

    .line 340
    return-object p0
.end method

.method public setFollowRedirects(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "followRedirects"    # Z

    .prologue
    .line 726
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->followRedirects:Z

    .line 727
    return-object p0
.end method

.method public setHeaders(Lcom/google/api/client/http/HttpHeaders;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "headers"    # Lcom/google/api/client/http/HttpHeaders;

    .prologue
    .line 538
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/http/HttpHeaders;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->headers:Lcom/google/api/client/http/HttpHeaders;

    .line 539
    return-object p0
.end method

.method public setInterceptor(Lcom/google/api/client/http/HttpExecuteInterceptor;)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "interceptor"    # Lcom/google/api/client/http/HttpExecuteInterceptor;

    .prologue
    .line 596
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->interceptor:Lcom/google/api/client/http/HttpExecuteInterceptor;

    .line 597
    return-object p0
.end method

.method public setLoggingEnabled(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "loggingEnabled"    # Z

    .prologue
    .line 440
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->loggingEnabled:Z

    .line 441
    return-object p0
.end method

.method public setMethod(Lcom/google/api/client/http/HttpMethod;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "method"    # Lcom/google/api/client/http/HttpMethod;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 224
    invoke-virtual {p1}, Lcom/google/api/client/http/HttpMethod;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/api/client/http/HttpRequest;->setRequestMethod(Ljava/lang/String;)Lcom/google/api/client/http/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public setNumberOfRetries(I)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "numRetries"    # I

    .prologue
    .line 643
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 644
    iput p1, p0, Lcom/google/api/client/http/HttpRequest;->numRetries:I

    .line 645
    return-object p0

    .line 643
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setParser(Lcom/google/api/client/util/ObjectParser;)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "parser"    # Lcom/google/api/client/util/ObjectParser;

    .prologue
    .line 679
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->objectParser:Lcom/google/api/client/util/ObjectParser;

    .line 680
    return-object p0
.end method

.method public setReadTimeout(I)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "readTimeout"    # I

    .prologue
    .line 514
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 515
    iput p1, p0, Lcom/google/api/client/http/HttpRequest;->readTimeout:I

    .line 516
    return-object p0

    .line 514
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setRequestMethod(Ljava/lang/String;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "requestMethod"    # Ljava/lang/String;

    .prologue
    .line 243
    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/google/api/client/http/HttpMediaType;->matchesToken(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_0
    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 244
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->requestMethod:Ljava/lang/String;

    .line 245
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 246
    const-string v0, "DELETE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 247
    sget-object v0, Lcom/google/api/client/http/HttpMethod;->DELETE:Lcom/google/api/client/http/HttpMethod;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 249
    :cond_1
    const-string v0, "GET"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 250
    sget-object v0, Lcom/google/api/client/http/HttpMethod;->GET:Lcom/google/api/client/http/HttpMethod;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 252
    :cond_2
    const-string v0, "HEAD"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 253
    sget-object v0, Lcom/google/api/client/http/HttpMethod;->HEAD:Lcom/google/api/client/http/HttpMethod;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 255
    :cond_3
    const-string v0, "PATCH"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 256
    sget-object v0, Lcom/google/api/client/http/HttpMethod;->PATCH:Lcom/google/api/client/http/HttpMethod;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 258
    :cond_4
    const-string v0, "POST"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 259
    sget-object v0, Lcom/google/api/client/http/HttpMethod;->POST:Lcom/google/api/client/http/HttpMethod;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 261
    :cond_5
    const-string v0, "PUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 262
    sget-object v0, Lcom/google/api/client/http/HttpMethod;->PUT:Lcom/google/api/client/http/HttpMethod;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->method:Lcom/google/api/client/http/HttpMethod;

    .line 264
    :cond_6
    return-object p0

    .line 243
    :cond_7
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setResponseHeaders(Lcom/google/api/client/http/HttpHeaders;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "responseHeaders"    # Lcom/google/api/client/http/HttpHeaders;

    .prologue
    .line 575
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/http/HttpHeaders;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->responseHeaders:Lcom/google/api/client/http/HttpHeaders;

    .line 576
    return-object p0
.end method

.method public setRetryOnExecuteIOException(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "retryOnExecuteIOException"    # Z

    .prologue
    .line 776
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->retryOnExecuteIOException:Z

    .line 777
    return-object p0
.end method

.method public setSuppressUserAgentSuffix(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "suppressUserAgentSuffix"    # Z

    .prologue
    .line 799
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->suppressUserAgentSuffix:Z

    .line 800
    return-object p0
.end method

.method public setThrowExceptionOnExecuteError(Z)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "throwExceptionOnExecuteError"    # Z

    .prologue
    .line 751
    iput-boolean p1, p0, Lcom/google/api/client/http/HttpRequest;->throwExceptionOnExecuteError:Z

    .line 752
    return-object p0
.end method

.method public setUnsuccessfulResponseHandler(Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;)Lcom/google/api/client/http/HttpRequest;
    .locals 0
    .param p1, "unsuccessfulResponseHandler"    # Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;

    .prologue
    .line 616
    iput-object p1, p0, Lcom/google/api/client/http/HttpRequest;->unsuccessfulResponseHandler:Lcom/google/api/client/http/HttpUnsuccessfulResponseHandler;

    .line 617
    return-object p0
.end method

.method public setUrl(Lcom/google/api/client/http/GenericUrl;)Lcom/google/api/client/http/HttpRequest;
    .locals 1
    .param p1, "url"    # Lcom/google/api/client/http/GenericUrl;

    .prologue
    .line 282
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/api/client/http/GenericUrl;

    iput-object v0, p0, Lcom/google/api/client/http/HttpRequest;->url:Lcom/google/api/client/http/GenericUrl;

    .line 283
    return-object p0
.end method
