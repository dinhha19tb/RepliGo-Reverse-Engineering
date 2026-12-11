.class public Lcom/box/boxjavalibv2/requests/UploadFileRequest;
.super Lcom/box/restclientv2/requests/DefaultBoxRequest;
.source "UploadFileRequest.java"


# static fields
.field private static final URI:Ljava/lang/String; = "/files/content"


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)V
    .locals 6
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 37
    invoke-static {}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->getUri()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/box/restclientv2/RestMethod;->POST:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 38
    const/16 v0, 0xc9

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->setExpectedResponseCode(I)V

    .line 39
    return-void
.end method

.method public static getUri()Ljava/lang/String;
    .locals 1

    .prologue
    .line 47
    const-string v0, "/files/content"

    return-object v0
.end method


# virtual methods
.method public getApiUrlPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 62
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v0

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getUploadUrlPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAuthority()Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v0

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getUploadUrlAuthority()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 52
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v0

    invoke-interface {v0}, Lcom/box/restclientv2/interfaces/IBoxConfig;->getUploadUrlScheme()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
