.class public Lcom/box/boxjavalibv2/requests/DeleteCollaborationRequest;
.super Lcom/box/restclientv2/requests/DefaultBoxRequest;
.source "DeleteCollaborationRequest.java"


# static fields
.field private static final URI:Ljava/lang/String; = "/collaborations/%s"


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 6
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p3, "collabId"    # Ljava/lang/String;
    .param p4, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 32
    invoke-static {p3}, Lcom/box/boxjavalibv2/requests/DeleteCollaborationRequest;->getUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/box/restclientv2/RestMethod;->DELETE:Lcom/box/restclientv2/RestMethod;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/box/restclientv2/requests/DefaultBoxRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/restclientv2/RestMethod;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 33
    const/16 v0, 0xcc

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/DeleteCollaborationRequest;->setExpectedResponseCode(I)V

    .line 34
    return-void
.end method

.method public static getUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "collabId"    # Ljava/lang/String;

    .prologue
    .line 44
    const-string v0, "/collaborations/%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
