.class public Lcom/box/restclientv2/interfaces/InterfacesTest;
.super Ljava/lang/Object;
.source "InterfacesTest.java"


# instance fields
.field private auth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

.field private client:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

.field private cookie:Lcom/box/restclientv2/interfaces/ICookie;

.field private final parsedResponse:Ljava/lang/String;

.field private request:Lcom/box/restclientv2/interfaces/IBoxRequest;

.field private response:Lcom/box/restclientv2/interfaces/IBoxResponse;

.field private responseParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const-string v0, "parsed response"

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->parsedResponse:Ljava/lang/String;

    .line 24
    return-void
.end method

.method static synthetic access$0(Lcom/box/restclientv2/interfaces/InterfacesTest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->response:Lcom/box/restclientv2/interfaces/IBoxResponse;

    return-object v0
.end method

.method static synthetic access$1(Lcom/box/restclientv2/interfaces/InterfacesTest;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->auth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    return-object v0
.end method

.method static synthetic access$2(Lcom/box/restclientv2/interfaces/InterfacesTest;)Lcom/box/restclientv2/interfaces/ICookie;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->cookie:Lcom/box/restclientv2/interfaces/ICookie;

    return-object v0
.end method


# virtual methods
.method public setUp()V
    .locals 1
    .annotation runtime Lorg/junit/Before;
    .end annotation

    .prologue
    .line 36
    new-instance v0, Lcom/box/restclientv2/interfaces/InterfacesTest$1;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/interfaces/InterfacesTest$1;-><init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->auth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    .line 42
    new-instance v0, Lcom/box/restclientv2/interfaces/InterfacesTest$2;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/interfaces/InterfacesTest$2;-><init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->cookie:Lcom/box/restclientv2/interfaces/ICookie;

    .line 49
    new-instance v0, Lcom/box/restclientv2/interfaces/InterfacesTest$3;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/interfaces/InterfacesTest$3;-><init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->client:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .line 57
    new-instance v0, Lcom/box/restclientv2/interfaces/InterfacesTest$4;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/interfaces/InterfacesTest$4;-><init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->request:Lcom/box/restclientv2/interfaces/IBoxRequest;

    .line 140
    new-instance v0, Lcom/box/restclientv2/interfaces/InterfacesTest$5;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/interfaces/InterfacesTest$5;-><init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->response:Lcom/box/restclientv2/interfaces/IBoxResponse;

    .line 148
    new-instance v0, Lcom/box/restclientv2/interfaces/InterfacesTest$6;

    invoke-direct {v0, p0}, Lcom/box/restclientv2/interfaces/InterfacesTest$6;-><init>(Lcom/box/restclientv2/interfaces/InterfacesTest;)V

    iput-object v0, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->responseParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    .line 156
    return-void
.end method

.method public testInterfacesE2E()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .annotation runtime Lorg/junit/Test;
    .end annotation

    .prologue
    .line 160
    const/4 v2, 0x0

    .line 162
    .local v2, "theResponse":Lcom/box/restclientv2/interfaces/IBoxResponse;
    :try_start_0
    iget-object v3, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->client:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    iget-object v4, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->request:Lcom/box/restclientv2/interfaces/IBoxRequest;

    invoke-interface {v3, v4}, Lcom/box/restclientv2/interfaces/IBoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    :try_end_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 168
    :goto_0
    iget-object v3, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->response:Lcom/box/restclientv2/interfaces/IBoxResponse;

    invoke-static {v3, v2}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 169
    const/4 v1, 0x0

    .line 171
    .local v1, "result":Ljava/lang/Object;
    :try_start_1
    iget-object v3, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->response:Lcom/box/restclientv2/interfaces/IBoxResponse;

    iget-object v4, p0, Lcom/box/restclientv2/interfaces/InterfacesTest;->responseParser:Lcom/box/restclientv2/interfaces/IBoxResponseParser;

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Lcom/box/restclientv2/interfaces/IBoxResponse;->parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;
    :try_end_1
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v1

    .line 176
    .end local v1    # "result":Ljava/lang/Object;
    :goto_1
    const-string v3, "parsed response"

    invoke-static {v3, v1}, Ljunit/framework/Assert;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 177
    return-void

    .line 164
    :catch_0
    move-exception v0

    .line 165
    .local v0, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    goto :goto_0

    .line 173
    .end local v0    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    .restart local v1    # "result":Ljava/lang/Object;
    :catch_1
    move-exception v0

    .line 174
    .restart local v0    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-static {}, Ljunit/framework/Assert;->fail()V

    goto :goto_1
.end method
