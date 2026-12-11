.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxSharedLinkRequestObject.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 17
    return-void
.end method

.method public static createSharedLinkRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    .locals 1
    .param p0, "accessLevel"    # Ljava/lang/String;

    .prologue
    .line 27
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->setAccess(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getAccess()Ljava/lang/String;
    .locals 1

    .prologue
    .line 36
    const-string v0, "access"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getPermissions()Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;
    .locals 1

    .prologue
    .line 82
    const-string v0, "permissions"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    return-object v0
.end method

.method public getUnshared_at()Ljava/util/Date;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .prologue
    .line 59
    const-string v0, "unshared_at"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->parseSilently(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public setAccess(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    .locals 1
    .param p1, "accessLevel"    # Ljava/lang/String;

    .prologue
    .line 47
    const-string v0, "access"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 48
    return-object p0
.end method

.method public setPermissions(Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    .locals 1
    .param p1, "permissionsEntity"    # Lcom/box/boxjavalibv2/dao/BoxSharedLinkPermissions;

    .prologue
    .line 93
    const-string v0, "permissions"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 94
    return-object p0
.end method

.method public setUnshared_at(Ljava/util/Date;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;
    .locals 2
    .param p1, "unsharedAt"    # Ljava/util/Date;

    .prologue
    .line 71
    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 72
    .local v0, "date":Ljava/lang/String;
    :goto_0
    const-string v1, "unshared_at"

    invoke-virtual {p0, v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxSharedLinkRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 73
    return-object p0

    .line 71
    .end local v0    # "date":Ljava/lang/String;
    :cond_0
    const-string v0, "null"

    goto :goto_0
.end method
