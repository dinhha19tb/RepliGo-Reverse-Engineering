.class public Lcom/box/restclientv2/authorization/oauthmultithread/MockRequest;
.super Lcom/box/restclientv2/requests/DefaultBoxRequest;
.source "MockRequest.java"


# direct methods
.method public constructor <init>()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 13
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v1

    new-instance v2, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    invoke-direct {v2, v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    const-string v3, "uri"

    sget-object v4, Lcom/box/restclientv2/RestMethod;->GET:Lcom/box/restclientv2/RestMethod;

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 14
    return-void
.end method
