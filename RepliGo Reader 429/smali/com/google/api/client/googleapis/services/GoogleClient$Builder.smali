.class public Lcom/google/api/client/googleapis/services/GoogleClient$Builder;
.super Lcom/google/api/client/http/json/JsonHttpClient$Builder;
.source "GoogleClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/api/client/googleapis/services/GoogleClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private suppressPatternChecks:Z


# direct methods
.method protected constructor <init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Lcom/google/api/client/http/GenericUrl;)V
    .locals 0
    .param p1, "transport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "jsonFactory"    # Lcom/google/api/client/json/JsonFactory;
    .param p3, "baseUrl"    # Lcom/google/api/client/http/GenericUrl;

    .prologue
    .line 304
    invoke-direct {p0, p1, p2, p3}, Lcom/google/api/client/http/json/JsonHttpClient$Builder;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Lcom/google/api/client/http/GenericUrl;)V

    .line 305
    return-void
.end method

.method public constructor <init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Ljava/lang/String;Ljava/lang/String;Lcom/google/api/client/http/HttpRequestInitializer;)V
    .locals 0
    .param p1, "transport"    # Lcom/google/api/client/http/HttpTransport;
    .param p2, "jsonFactory"    # Lcom/google/api/client/json/JsonFactory;
    .param p3, "rootUrl"    # Ljava/lang/String;
    .param p4, "servicePath"    # Ljava/lang/String;
    .param p5, "httpRequestInitializer"    # Lcom/google/api/client/http/HttpRequestInitializer;

    .prologue
    .line 320
    invoke-direct/range {p0 .. p5}, Lcom/google/api/client/http/json/JsonHttpClient$Builder;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Ljava/lang/String;Ljava/lang/String;Lcom/google/api/client/http/HttpRequestInitializer;)V

    .line 321
    return-void
.end method


# virtual methods
.method public build()Lcom/google/api/client/googleapis/services/GoogleClient;
    .locals 10

    .prologue
    .line 326
    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->isBaseUrlUsed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 327
    new-instance v0, Lcom/google/api/client/googleapis/services/GoogleClient;

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getTransport()Lcom/google/api/client/http/HttpTransport;

    move-result-object v1

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getJsonHttpRequestInitializer()Lcom/google/api/client/http/json/JsonHttpRequestInitializer;

    move-result-object v2

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getHttpRequestInitializer()Lcom/google/api/client/http/HttpRequestInitializer;

    move-result-object v3

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getJsonFactory()Lcom/google/api/client/json/JsonFactory;

    move-result-object v4

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getObjectParser()Lcom/google/api/client/json/JsonObjectParser;

    move-result-object v5

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getBaseUrl()Lcom/google/api/client/http/GenericUrl;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/api/client/http/GenericUrl;->build()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getApplicationName()Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lcom/google/api/client/googleapis/services/GoogleClient;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/http/json/JsonHttpRequestInitializer;Lcom/google/api/client/http/HttpRequestInitializer;Lcom/google/api/client/json/JsonFactory;Lcom/google/api/client/json/JsonObjectParser;Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/google/api/client/googleapis/services/GoogleClient;

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getTransport()Lcom/google/api/client/http/HttpTransport;

    move-result-object v1

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getJsonHttpRequestInitializer()Lcom/google/api/client/http/json/JsonHttpRequestInitializer;

    move-result-object v2

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getHttpRequestInitializer()Lcom/google/api/client/http/HttpRequestInitializer;

    move-result-object v3

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getJsonFactory()Lcom/google/api/client/json/JsonFactory;

    move-result-object v4

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getObjectParser()Lcom/google/api/client/json/JsonObjectParser;

    move-result-object v5

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getRootUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getServicePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getApplicationName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->getSuppressPatternChecks()Z

    move-result v9

    invoke-direct/range {v0 .. v9}, Lcom/google/api/client/googleapis/services/GoogleClient;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/http/json/JsonHttpRequestInitializer;Lcom/google/api/client/http/HttpRequestInitializer;Lcom/google/api/client/json/JsonFactory;Lcom/google/api/client/json/JsonObjectParser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0
.end method

.method public bridge synthetic build()Lcom/google/api/client/http/json/JsonHttpClient;
    .locals 1

    .prologue
    .line 267
    invoke-virtual {p0}, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->build()Lcom/google/api/client/googleapis/services/GoogleClient;

    move-result-object v0

    return-object v0
.end method

.method public final getSuppressPatternChecks()Z
    .locals 1

    .prologue
    .line 279
    iget-boolean v0, p0, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->suppressPatternChecks:Z

    return v0
.end method

.method public setSuppressPatternChecks(Z)Lcom/google/api/client/googleapis/services/GoogleClient$Builder;
    .locals 0
    .param p1, "suppressPatternChecks"    # Z

    .prologue
    .line 292
    iput-boolean p1, p0, Lcom/google/api/client/googleapis/services/GoogleClient$Builder;->suppressPatternChecks:Z

    .line 293
    return-object p0
.end method
