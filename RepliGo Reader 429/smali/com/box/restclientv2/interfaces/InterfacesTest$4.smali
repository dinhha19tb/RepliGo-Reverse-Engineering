.class Lcom/box/restclientv2/interfaces/InterfacesTest$4;
.super Ljava/lang/Object;
.source "InterfacesTest.java"

# interfaces
.implements Lcom/box/restclientv2/interfaces/IBoxRequest;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/restclientv2/interfaces/InterfacesTest;->setUp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;


# direct methods
.method constructor <init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$4;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 125
    return-void
.end method

.method public addQueryParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 119
    return-void
.end method

.method public getApiUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 112
    const-string v0, "/2.0/"

    return-object v0
.end method

.method public getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 1

    .prologue
    .line 61
    iget-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$4;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    invoke-static {v0}, Lcom/box/restclientv2/interfaces/InterfacesTest;->access$1(Lcom/box/restclientv2/interfaces/InterfacesTest;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v0

    return-object v0
.end method

.method public getAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 107
    const-string v0, "api.box.com"

    return-object v0
.end method

.method public getCookie()Lcom/box/restclientv2/interfaces/ICookie;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest$4;->this$0:Lcom/box/restclientv2/interfaces/InterfacesTest;

    invoke-static {v0}, Lcom/box/restclientv2/interfaces/InterfacesTest;->access$2(Lcom/box/restclientv2/interfaces/InterfacesTest;)Lcom/box/restclientv2/interfaces/ICookie;

    move-result-object v0

    return-object v0
.end method

.method public getExpectedResponseCode()I
    .locals 1

    .prologue
    .line 97
    const/16 v0, 0xc8

    return v0
.end method

.method public getHttpParams()Lorg/apache/http/params/HttpParams;
    .locals 1

    .prologue
    .line 82
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    return-object v0
.end method

.method public getRequestEntity()Lorg/apache/http/HttpEntity;
    .locals 3

    .prologue
    .line 72
    :try_start_0
    new-instance v1, Lorg/apache/http/entity/StringEntity;

    const-string v2, ""

    invoke-direct {v1, v2}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :goto_0
    return-object v1

    .line 74
    :catch_0
    move-exception v0

    .line 75
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    .line 76
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getRestMethod()Lcom/box/restclientv2/RestMethod;
    .locals 1

    .prologue
    .line 92
    sget-object v0, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    return-object v0
.end method

.method public getScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 102
    const-string v0, "https:"

    return-object v0
.end method

.method public prepareRequest()Lorg/apache/http/client/methods/HttpUriRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 87
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0}, Lorg/apache/http/client/methods/HttpGet;-><init>()V

    return-object v0
.end method

.method public setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V
    .locals 0
    .param p1, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    .prologue
    .line 131
    return-void
.end method

.method public setCookie(Lcom/box/restclientv2/interfaces/ICookie;)V
    .locals 0
    .param p1, "cookie"    # Lcom/box/restclientv2/interfaces/ICookie;

    .prologue
    .line 137
    return-void
.end method
