.class public Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;
.super Lcom/box/boxjavalibv2/BoxRESTClient;
.source "MockRestClient.java"


# static fields
.field public static final INCOMING_AUTH_HEADER:Ljava/lang/String; = "incoming_oauth"

.field public static volatile accessToken:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/box/boxjavalibv2/BoxRESTClient;-><init>()V

    return-void
.end method

.method private checkOAuth(Lorg/apache/http/client/methods/HttpUriRequest;)Z
    .locals 3
    .param p1, "request"    # Lorg/apache/http/client/methods/HttpUriRequest;

    .prologue
    .line 42
    const-string v1, "Authorization"

    invoke-interface {p1, v1}, Lorg/apache/http/client/methods/HttpUriRequest;->getHeaders(Ljava/lang/String;)[Lorg/apache/http/Header;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v0

    .line 43
    .local v0, "header":Ljava/lang/String;
    sget-object v1, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->accessToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    return v1
.end method

.method private createStatusLine(I)Lorg/apache/http/StatusLine;
    .locals 4
    .param p1, "statusCode"    # I

    .prologue
    .line 37
    new-instance v0, Lorg/apache/http/ProtocolVersion;

    const-string v1, "tst"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/apache/http/ProtocolVersion;-><init>(Ljava/lang/String;II)V

    .line 38
    .local v0, "pv":Lorg/apache/http/ProtocolVersion;
    new-instance v1, Lorg/apache/http/message/BasicStatusLine;

    const-string v2, ""

    invoke-direct {v1, v0, p1, v2}, Lorg/apache/http/message/BasicStatusLine;-><init>(Lorg/apache/http/ProtocolVersion;ILjava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method protected getResponse(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;
    .locals 3
    .param p1, "request"    # Lorg/apache/http/client/methods/HttpUriRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    invoke-direct {p0, p1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->checkOAuth(Lorg/apache/http/client/methods/HttpUriRequest;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 26
    new-instance v0, Lorg/apache/http/message/BasicHttpResponse;

    const/16 v1, 0xc8

    invoke-direct {p0, v1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->createStatusLine(I)Lorg/apache/http/StatusLine;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/message/BasicHttpResponse;-><init>(Lorg/apache/http/StatusLine;)V

    .line 33
    .local v0, "response":Lorg/apache/http/HttpResponse;
    :goto_0
    return-object v0

    .line 29
    .end local v0    # "response":Lorg/apache/http/HttpResponse;
    :cond_0
    new-instance v0, Lorg/apache/http/message/BasicHttpResponse;

    const/16 v1, 0x193

    invoke-direct {p0, v1}, Lcom/box/restclientv2/authorization/oauthmultithread/MockRestClient;->createStatusLine(I)Lorg/apache/http/StatusLine;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/message/BasicHttpResponse;-><init>(Lorg/apache/http/StatusLine;)V

    .line 30
    .restart local v0    # "response":Lorg/apache/http/HttpResponse;
    const-string v1, "WWW-Authenticate"

    const-string v2, "error=invalid_token"

    invoke-interface {v0, v1, v2}, Lorg/apache/http/HttpResponse;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string v1, "Authorization"

    invoke-interface {p1, v1}, Lorg/apache/http/client/methods/HttpUriRequest;->getHeaders(Ljava/lang/String;)[Lorg/apache/http/Header;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, v1}, Lorg/apache/http/HttpResponse;->addHeader(Lorg/apache/http/Header;)V

    goto :goto_0
.end method
