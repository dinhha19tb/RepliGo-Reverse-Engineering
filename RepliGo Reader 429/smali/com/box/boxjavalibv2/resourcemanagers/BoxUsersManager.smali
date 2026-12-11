.class public final Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;
.super Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;
.source "BoxUsersManager.java"


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V
    .locals 0
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "resourceHub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p5, "restClient"    # Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .prologue
    .line 56
    invoke-direct/range {p0 .. p5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    .line 57
    return-void
.end method

.method public static getEmailAliases(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;
    .locals 5
    .param p0, "collection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/box/boxjavalibv2/dao/BoxCollection;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxEmailAlias;",
            ">;"
        }
    .end annotation

    .prologue
    .line 278
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 279
    .local v0, "aliases":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxEmailAlias;>;"
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v1

    .line 280
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 285
    return-object v0

    .line 280
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .line 281
    .local v2, "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    instance-of v4, v2, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    if-eqz v4, :cond_0

    .line 282
    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    .end local v2    # "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static getUsers(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;
    .locals 5
    .param p0, "collection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/box/boxjavalibv2/dao/BoxCollection;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxUser;",
            ">;"
        }
    .end annotation

    .prologue
    .line 260
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 261
    .local v2, "users":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxUser;>;"
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v0

    .line 262
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 267
    return-object v2

    .line 262
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .line 263
    .local v1, "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    instance-of v4, v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    if-eqz v4, :cond_0

    .line 264
    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    .end local v1    # "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method


# virtual methods
.method public addEmailAlias(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)Lcom/box/boxjavalibv2/dao/BoxEmailAlias;
    .locals 3
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 205
    new-instance v0, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 206
    .local v0, "request":Lcom/box/boxjavalibv2/requests/CreateEmailAliasRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIAS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxEmailAlias;

    return-object v1
.end method

.method public createEnterpriseUser(Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 3
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 140
    new-instance v0, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 141
    .local v0, "request":Lcom/box/boxjavalibv2/requests/CreateEnterpriseUserRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v1
.end method

.method public deleteEmailAlias(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 6
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "emailId"    # Ljava/lang/String;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 227
    new-instance v0, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 228
    .local v0, "request":Lcom/box/boxjavalibv2/requests/DeleteEmailAliasRequest;
    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->executeRequestWithNoResponseBody(Lcom/box/restclientv2/requests/DefaultBoxRequest;)V

    .line 229
    return-void
.end method

.method public getAllEnterpriseUser(Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .param p2, "filterTerm"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxUser;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 96
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Ljava/lang/String;)V

    .line 97
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetAllUsersInEnterpriseRequest;
    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USERS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    .line 98
    .local v0, "collection":Lcom/box/boxjavalibv2/dao/BoxCollection;
    invoke-static {v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getUsers(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method public getCurrentUser(Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 3
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 73
    new-instance v0, Lcom/box/boxjavalibv2/requests/GetCurrentUserRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/requests/GetCurrentUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 74
    .local v0, "request":Lcom/box/boxjavalibv2/requests/GetCurrentUserRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v1
.end method

.method public getEmailAliases(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Ljava/util/List;
    .locals 4
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxEmailAlias;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 182
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetEmailAliasesRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/box/boxjavalibv2/requests/GetEmailAliasesRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 183
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetEmailAliasesRequest;
    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIASES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    .line 184
    .local v0, "collection":Lcom/box/boxjavalibv2/dao/BoxCollection;
    invoke-static {v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getEmailAliases(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method public moveFolderToAnotherUser(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFolder;
    .locals 6
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "folderId"    # Ljava/lang/String;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 121
    new-instance v0, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 122
    .local v0, "request":Lcom/box/boxjavalibv2/requests/MoveFolderToAnotherUserRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxFolder;

    return-object v1
.end method

.method public updateUserInformaiton(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 3
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 161
    new-instance v0, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/box/boxjavalibv2/requests/UpdateUserRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 162
    .local v0, "request":Lcom/box/boxjavalibv2/requests/UpdateUserRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v1
.end method

.method public updateUserPrimaryLogin(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)Lcom/box/boxjavalibv2/dao/BoxUser;
    .locals 3
    .param p1, "userId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 248
    new-instance v0, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxUserRequestObject;)V

    .line 249
    .local v0, "request":Lcom/box/boxjavalibv2/requests/UpdateUserLoginRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxUser;

    return-object v1
.end method
