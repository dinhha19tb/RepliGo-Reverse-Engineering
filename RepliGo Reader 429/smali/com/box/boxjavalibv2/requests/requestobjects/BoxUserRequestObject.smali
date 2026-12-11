.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxUserRequestObject.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 14
    return-void
.end method

.method public static addEmailAliasRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p0, "email"    # Ljava/lang/String;

    .prologue
    .line 63
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setEmailAlias(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static createEnterpriseUserRequestObject(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p0, "login"    # Ljava/lang/String;
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 31
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setLogin(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static moveFolderToAnotherUserRequestObject(Ljava/lang/String;Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p0, "destinationUserId"    # Ljava/lang/String;
    .param p1, "notify"    # Z

    .prologue
    .line 76
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;-><init>()V

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setNotifyUser(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setDestinationUser(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static updateUserInfoRequestObject(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p0, "notify"    # Z

    .prologue
    .line 43
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setNotifyUser(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static updateUserPrimaryLoginRequestObject(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p0, "login"    # Ljava/lang/String;

    .prologue
    .line 53
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->setLogin(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public setAddress(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "address"    # Ljava/lang/String;

    .prologue
    .line 173
    const-string v0, "address"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 174
    return-object p0
.end method

.method public setCanSeeManagedUsers(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "canSeeManagedUsers"    # Z

    .prologue
    .line 207
    const-string v0, "can_see_managed_users"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 208
    return-object p0
.end method

.method public setDestinationUser(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "destinationUserId"    # Ljava/lang/String;

    .prologue
    .line 110
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 111
    .local v0, "id":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    const-string v1, "owned_by"

    invoke-virtual {p0, v1, v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 113
    return-object p0
.end method

.method public setEmailAlias(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "email"    # Ljava/lang/String;

    .prologue
    .line 98
    const-string v0, "email"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 99
    return-object p0
.end method

.method public setEnterprise(Lcom/box/boxjavalibv2/dao/BoxEnterprise;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "enterprise"    # Lcom/box/boxjavalibv2/dao/BoxEnterprise;

    .prologue
    .line 248
    const-string v0, "enterprise"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 249
    return-object p0
.end method

.method public setExemptFromDeviceLimits(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "exemptFromDeviceLimits"    # Z

    .prologue
    .line 228
    const-string v0, "is_exempt_from_device_limits"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 229
    return-object p0
.end method

.method public setExemptFromLoginVerification(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "exemptFromLoginVerification"    # Z

    .prologue
    .line 238
    const-string v0, "is_exempt_from_login_verification"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 239
    return-object p0
.end method

.method public setJobTitle(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "jobTitle"    # Ljava/lang/String;

    .prologue
    .line 153
    const-string v0, "job_title"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 154
    return-object p0
.end method

.method public setLanguage(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "language"    # Ljava/lang/String;

    .prologue
    .line 133
    const-string v0, "language"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 134
    return-object p0
.end method

.method public setLogin(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "login"    # Ljava/lang/String;

    .prologue
    .line 87
    const-string v0, "login"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 88
    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 17
    const-string v0, "name"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    return-object p0
.end method

.method public setNotifyUser(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "notify"    # Z

    .prologue
    .line 260
    const-string v0, "notify"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 261
    return-object p0
.end method

.method public setPhone(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "phone"    # Ljava/lang/String;

    .prologue
    .line 163
    const-string v0, "phone"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 164
    return-object p0
.end method

.method public setRole(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "role"    # Ljava/lang/String;

    .prologue
    .line 123
    const-string v0, "role"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 124
    return-object p0
.end method

.method public setSpaceAmount(D)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "spaceAmount"    # D

    .prologue
    .line 183
    const-string v0, "space_amount"

    invoke-static {p1, p2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 184
    return-object p0
.end method

.method public setStatus(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 1
    .param p1, "status"    # Ljava/lang/String;

    .prologue
    .line 218
    const-string v0, "status"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 219
    return-object p0
.end method

.method public setSyncEnabled(Z)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 2
    .param p1, "isSyncEnabled"    # Z

    .prologue
    .line 143
    const-string v0, "is_sync_enabled"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 144
    return-object p0
.end method

.method public setTrackingCodes(Ljava/util/LinkedHashMap;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;"
        }
    .end annotation

    .prologue
    .line 193
    .local p1, "trackingCodes":Ljava/util/LinkedHashMap;, "Ljava/util/LinkedHashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v1, Lcom/box/boxjavalibv2/jsonentities/PairArrayJSONStringEntity;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/jsonentities/PairArrayJSONStringEntity;-><init>()V

    .line 194
    .local v1, "list":Lcom/box/boxjavalibv2/jsonentities/PairArrayJSONStringEntity;
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 197
    const-string v2, "tracking_codes"

    invoke-virtual {p0, v2, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;->put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .line 198
    return-object p0

    .line 194
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 195
    .local v0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/box/boxjavalibv2/jsonentities/PairArrayJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method
