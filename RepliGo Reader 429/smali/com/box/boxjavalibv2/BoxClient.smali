.class public Lcom/box/boxjavalibv2/BoxClient;
.super Lcom/box/boxjavalibv2/dao/BoxBase;
.source "BoxClient.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;


# static fields
.field private static synthetic $SWITCH_TABLE$com$box$boxjavalibv2$dao$BoxResourceType:[I = null

.field private static final DEFAULT_AUTO_REFRESH:Z = true


# instance fields
.field private final auth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

.field private final authController:Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

.field private final collaborationsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxCollaborationsManager;

.field private final commentsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;

.field private final eventsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxEventsManager;

.field private final filesManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

.field private final foldersManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

.field private final jsonParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

.field private mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

.field private final oauthManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

.field private final resourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

.field private final restClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

.field private final searchManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxSearchManager;

.field private final usersManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;


# direct methods
.method static synthetic $SWITCH_TABLE$com$box$boxjavalibv2$dao$BoxResourceType()[I
    .locals 3

    .prologue
    .line 47
    sget-object v0, Lcom/box/boxjavalibv2/BoxClient;->$SWITCH_TABLE$com$box$boxjavalibv2$dao$BoxResourceType:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->values()[Lcom/box/boxjavalibv2/dao/BoxResourceType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ADMIN_SETTINGS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x1b

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_1a

    :goto_1
    :try_start_1
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_19

    :goto_2
    :try_start_2
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COLLABORATIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_18

    :goto_3
    :try_start_3
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_17

    :goto_4
    :try_start_4
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_16

    :goto_5
    :try_start_5
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIAS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_15

    :goto_6
    :try_start_6
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EMAIL_ALIASES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x12

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_14

    :goto_7
    :try_start_7
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ERROR:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x14

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_13

    :goto_8
    :try_start_8
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EVENT:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x15

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_12

    :goto_9
    :try_start_9
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->EVENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x16

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_11

    :goto_a
    :try_start_a
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_10

    :goto_b
    :try_start_b
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_f

    :goto_c
    :try_start_c
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_e

    :goto_d
    :try_start_d
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :goto_e
    :try_start_e
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_c

    :goto_f
    :try_start_f
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ITEM:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_b

    :goto_10
    :try_start_10
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ITEMS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_a

    :goto_11
    :try_start_11
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->LOCK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x19

    aput v2, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_9

    :goto_12
    :try_start_12
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->OAUTH_DATA:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x13

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_8

    :goto_13
    :try_start_13
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->PREVIEW:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_7

    :goto_14
    :try_start_14
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->REALTIME_SERVER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x18

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_6

    :goto_15
    :try_start_15
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->SERVICE_ACTION:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x1a

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_5

    :goto_16
    :try_start_16
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->UPDATES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x17

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_4

    :goto_17
    :try_start_17
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_3

    :goto_18
    :try_start_18
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->USERS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_2

    :goto_19
    :try_start_19
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->WEB_LINK:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_1

    :goto_1a
    :try_start_1a
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->WEB_LINKS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_0

    :goto_1b
    sput-object v0, Lcom/box/boxjavalibv2/BoxClient;->$SWITCH_TABLE$com$box$boxjavalibv2$dao$BoxResourceType:[I

    goto/16 :goto_0

    :catch_0
    move-exception v1

    goto :goto_1b

    :catch_1
    move-exception v1

    goto :goto_1a

    :catch_2
    move-exception v1

    goto :goto_19

    :catch_3
    move-exception v1

    goto :goto_18

    :catch_4
    move-exception v1

    goto :goto_17

    :catch_5
    move-exception v1

    goto :goto_16

    :catch_6
    move-exception v1

    goto :goto_15

    :catch_7
    move-exception v1

    goto :goto_14

    :catch_8
    move-exception v1

    goto :goto_13

    :catch_9
    move-exception v1

    goto :goto_12

    :catch_a
    move-exception v1

    goto :goto_11

    :catch_b
    move-exception v1

    goto/16 :goto_10

    :catch_c
    move-exception v1

    goto/16 :goto_f

    :catch_d
    move-exception v1

    goto/16 :goto_e

    :catch_e
    move-exception v1

    goto/16 :goto_d

    :catch_f
    move-exception v1

    goto/16 :goto_c

    :catch_10
    move-exception v1

    goto/16 :goto_b

    :catch_11
    move-exception v1

    goto/16 :goto_a

    :catch_12
    move-exception v1

    goto/16 :goto_9

    :catch_13
    move-exception v1

    goto/16 :goto_8

    :catch_14
    move-exception v1

    goto/16 :goto_7

    :catch_15
    move-exception v1

    goto/16 :goto_6

    :catch_16
    move-exception v1

    goto/16 :goto_5

    :catch_17
    move-exception v1

    goto/16 :goto_4

    :catch_18
    move-exception v1

    goto/16 :goto_3

    :catch_19
    move-exception v1

    goto/16 :goto_2

    :catch_1a
    move-exception v1

    goto/16 :goto_1
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 97
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/box/boxjavalibv2/BoxClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 98
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V
    .locals 6
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .param p3, "hub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p4, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .prologue
    .line 78
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxBase;-><init>()V

    .line 79
    if-nez p3, :cond_0

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->createResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object p3

    .end local p3    # "hub":Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    :cond_0
    iput-object p3, p0, Lcom/box/boxjavalibv2/BoxClient;->resourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    .line 80
    if-nez p4, :cond_1

    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->resourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/BoxClient;->createJSONParser(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object p4

    .end local p4    # "parser":Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    :cond_1
    iput-object p4, p0, Lcom/box/boxjavalibv2/BoxClient;->jsonParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .line 81
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->createRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v0

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->restClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .line 82
    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/BoxClient;->createAuthDataController(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

    move-result-object v0

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->authController:Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

    .line 83
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->authController:Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/BoxClient;->createAuthorization(Lcom/box/boxjavalibv2/interfaces/IAuthDataController;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v0

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->auth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    .line 85
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->filesManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    .line 86
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->foldersManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    .line 87
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxSearchManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxSearchManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->searchManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxSearchManager;

    .line 88
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxEventsManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxEventsManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->eventsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxEventsManager;

    .line 89
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxCollaborationsManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxCollaborationsManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->collaborationsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxCollaborationsManager;

    .line 90
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->commentsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;

    .line 91
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->usersManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;

    .line 92
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    iput-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->oauthManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

    .line 93
    return-void
.end method


# virtual methods
.method public addOAuthRefreshListener(Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;

    .prologue
    .line 144
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->addOAuthRefreshListener(Lcom/box/boxjavalibv2/authorization/OAuthRefreshListener;)V

    .line 145
    return-void
.end method

.method public authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V
    .locals 1
    .param p1, "authData"    # Lcom/box/boxjavalibv2/interfaces/IAuthData;

    .prologue
    .line 318
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v0

    check-cast p1, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .end local p1    # "authData":Lcom/box/boxjavalibv2/interfaces/IAuthData;
    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setOAuthData(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V

    .line 319
    return-void
.end method

.method public authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthFlowUI;ZLcom/box/boxjavalibv2/interfaces/IAuthFlowListener;)V
    .locals 0
    .param p1, "authFlowUI"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowUI;
    .param p2, "autoRefreshOAuth"    # Z
    .param p3, "listener"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .prologue
    .line 334
    iput-object p3, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 335
    invoke-interface {p1, p0}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowUI;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;)V

    .line 336
    return-void
.end method

.method public authenticateFromSecureStorage(Lcom/box/boxjavalibv2/interfaces/IAuthSecureStorage;)V
    .locals 1
    .param p1, "storage"    # Lcom/box/boxjavalibv2/interfaces/IAuthSecureStorage;

    .prologue
    .line 173
    invoke-interface {p1}, Lcom/box/boxjavalibv2/interfaces/IAuthSecureStorage;->getAuth()Lcom/box/boxjavalibv2/interfaces/IAuthData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/BoxClient;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 174
    return-void
.end method

.method public createAuthDataController(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/interfaces/IAuthDataController;
    .locals 2
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;

    .prologue
    .line 431
    new-instance v0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;-><init>(Lcom/box/boxjavalibv2/BoxClient;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public createAuthorization(Lcom/box/boxjavalibv2/interfaces/IAuthDataController;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 2
    .param p1, "controller"    # Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

    .prologue
    .line 435
    new-instance v1, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->authController:Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

    check-cast v0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    invoke-direct {v1, v0}, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;-><init>(Lcom/box/boxjavalibv2/authorization/OAuthDataController;)V

    return-object v1
.end method

.method protected createJSONParser(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .locals 1
    .param p1, "resourceHub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    .prologue
    .line 383
    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct {v0, p1}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    return-object v0
.end method

.method protected createResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .locals 1

    .prologue
    .line 373
    new-instance v0, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonparsing/BoxResourceHub;-><init>()V

    return-object v0
.end method

.method protected createRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;
    .locals 1

    .prologue
    .line 414
    new-instance v0, Lcom/box/boxjavalibv2/BoxRESTClient;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/BoxRESTClient;-><init>()V

    return-object v0
.end method

.method public getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 1

    .prologue
    .line 444
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->auth:Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    return-object v0
.end method

.method public getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 154
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    return-object v0
.end method

.method public getAuthState()Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;
    .locals 1

    .prologue
    .line 355
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->getTokenState()Lcom/box/boxjavalibv2/authorization/OAuthDataController$OAuthTokenState;

    move-result-object v0

    return-object v0
.end method

.method public getCollaborationsManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxCollaborationsManager;
    .locals 1

    .prologue
    .line 295
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->collaborationsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxCollaborationsManager;

    return-object v0
.end method

.method public getCommentsManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;
    .locals 1

    .prologue
    .line 302
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->commentsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;

    return-object v0
.end method

.method public getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;
    .locals 1

    .prologue
    .line 364
    invoke-static {}, Lcom/box/boxjavalibv2/BoxConfig;->getInstance()Lcom/box/boxjavalibv2/BoxConfig;

    move-result-object v0

    return-object v0
.end method

.method public getEventsManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxEventsManager;
    .locals 1

    .prologue
    .line 288
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->eventsManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxEventsManager;

    return-object v0
.end method

.method public getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;
    .locals 1

    .prologue
    .line 183
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->filesManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    return-object v0
.end method

.method public getFoldersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;
    .locals 1

    .prologue
    .line 273
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->foldersManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    return-object v0
.end method

.method public getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .locals 1

    .prologue
    .line 396
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->jsonParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    return-object v0
.end method

.method public getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->authController:Lcom/box/boxjavalibv2/interfaces/IAuthDataController;

    check-cast v0, Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    return-object v0
.end method

.method public getOAuthManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;
    .locals 1

    .prologue
    .line 192
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->oauthManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

    return-object v0
.end method

.method protected getOAuthTokenFromMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    .locals 1
    .param p1, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 462
    invoke-interface {p1}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    return-object v0
.end method

.method public getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .locals 1

    .prologue
    .line 392
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->resourceHub:Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    return-object v0
.end method

.method public getResourceManagerWithSharedLinkAuth(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxResourceManager;
    .locals 2
    .param p1, "type"    # Lcom/box/boxjavalibv2/dao/BoxResourceType;
    .param p2, "sharedLink"    # Ljava/lang/String;
    .param p3, "password"    # Ljava/lang/String;

    .prologue
    .line 256
    invoke-static {}, Lcom/box/boxjavalibv2/BoxClient;->$SWITCH_TABLE$com$box$boxjavalibv2$dao$BoxResourceType()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    sparse-switch v0, :sswitch_data_0

    .line 264
    new-instance v0, Lorg/apache/commons/lang/NotImplementedException;

    invoke-direct {v0}, Lorg/apache/commons/lang/NotImplementedException;-><init>()V

    throw v0

    .line 258
    :sswitch_0
    invoke-virtual {p0, p2, p3}, Lcom/box/boxjavalibv2/BoxClient;->getSharedFilesManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v0

    .line 262
    :goto_0
    return-object v0

    .line 260
    :sswitch_1
    invoke-virtual {p0, p2, p3}, Lcom/box/boxjavalibv2/BoxClient;->getSharedFoldersManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    move-result-object v0

    goto :goto_0

    .line 262
    :sswitch_2
    invoke-virtual {p0, p2, p3}, Lcom/box/boxjavalibv2/BoxClient;->getSharedCommentsManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;

    move-result-object v0

    goto :goto_0

    .line 256
    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_0
        0x8 -> :sswitch_1
        0xb -> :sswitch_2
    .end sparse-switch
.end method

.method protected getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;
    .locals 1

    .prologue
    .line 405
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->restClient:Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    return-object v0
.end method

.method public getSearchManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxSearchManager;
    .locals 1

    .prologue
    .line 280
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->searchManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxSearchManager;

    return-object v0
.end method

.method public getSharedCommentsManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;
    .locals 6
    .param p1, "sharedLink"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 244
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/BoxClient;->getSharedItemAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxCommentsManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    return-object v0
.end method

.method public getSharedFilesManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;
    .locals 6
    .param p1, "sharedLink"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 218
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/BoxClient;->getSharedItemAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    return-object v0
.end method

.method public getSharedFoldersManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;
    .locals 6
    .param p1, "sharedLink"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 231
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/BoxClient;->getSharedItemAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    return-object v0
.end method

.method public getSharedItemAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .locals 2
    .param p1, "sharedLink"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 427
    new-instance v1, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    invoke-direct {v1, v0, p1, p2}, Lcom/box/boxjavalibv2/authorization/SharedLinkAuthorization;-><init>(Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public getSharedItemsManager(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/resourcemanagers/BoxSharedItemsManager;
    .locals 6
    .param p1, "sharedLink"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 205
    new-instance v0, Lcom/box/boxjavalibv2/resourcemanagers/BoxSharedItemsManager;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/BoxClient;->getSharedItemAuth(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v4

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxSharedItemsManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    return-object v0
.end method

.method public getUsersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;
    .locals 1

    .prologue
    .line 309
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->usersManager:Lcom/box/boxjavalibv2/resourcemanagers/BoxUsersManager;

    return-object v0
.end method

.method public isAuthenticated()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 107
    :try_start_0
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    .line 110
    :cond_0
    :goto_0
    return v1

    .line 109
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    goto :goto_0
.end method

.method public onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    .locals 3
    .param p1, "event"    # Lcom/box/boxjavalibv2/interfaces/IAuthEvent;
    .param p2, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 340
    move-object v0, p1

    check-cast v0, Lcom/box/boxjavalibv2/events/OAuthEvent;

    .line 341
    .local v0, "oe":Lcom/box/boxjavalibv2/events/OAuthEvent;
    sget-object v1, Lcom/box/boxjavalibv2/events/OAuthEvent;->OAUTH_CREATED:Lcom/box/boxjavalibv2/events/OAuthEvent;

    if-ne v0, v1, :cond_0

    .line 342
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;

    invoke-virtual {p0, p2}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthTokenFromMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/authorization/OAuthAuthorization;->setOAuthData(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V

    .line 344
    :cond_0
    iget-object v1, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    if-eqz v1, :cond_1

    .line 345
    iget-object v1, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    invoke-interface {v1, p1, p2}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    .line 347
    :cond_1
    return-void
.end method

.method public onAuthFlowException(Ljava/lang/Exception;)V
    .locals 1
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 456
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    if-eqz v0, :cond_0

    .line 457
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    invoke-interface {v0, p1}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowException(Ljava/lang/Exception;)V

    .line 459
    :cond_0
    return-void
.end method

.method public onAuthFlowMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    .locals 1
    .param p1, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 449
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    if-eqz v0, :cond_0

    .line 450
    iget-object v0, p0, Lcom/box/boxjavalibv2/BoxClient;->mAuthListener:Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    invoke-interface {v0, p1}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    .line 452
    :cond_0
    return-void
.end method

.method public saveAuth(Lcom/box/boxjavalibv2/interfaces/IAuthSecureStorage;)V
    .locals 1
    .param p1, "storage"    # Lcom/box/boxjavalibv2/interfaces/IAuthSecureStorage;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 164
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/box/boxjavalibv2/interfaces/IAuthSecureStorage;->saveAuth(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 165
    return-void
.end method

.method public setAutoRefreshOAuth(Z)V
    .locals 1
    .param p1, "autoRefresh"    # Z

    .prologue
    .line 120
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthDataController;->setAutoRefreshOAuth(Z)V

    .line 121
    return-void
.end method

.method public setConnectionOpen(Z)V
    .locals 1
    .param p1, "connectionOpen"    # Z

    .prologue
    .line 124
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/BoxRESTClient;

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/BoxRESTClient;->setConnectionOpen(Z)V

    .line 125
    return-void
.end method

.method public setConnectionTimeOut(I)V
    .locals 1
    .param p1, "timeOut"    # I

    .prologue
    .line 133
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/BoxClient;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/BoxRESTClient;

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/BoxRESTClient;->setConnectionTimeOut(I)V

    .line 134
    return-void
.end method
