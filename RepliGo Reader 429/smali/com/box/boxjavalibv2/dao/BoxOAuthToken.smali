.class public Lcom/box/boxjavalibv2/dao/BoxOAuthToken;
.super Lcom/box/boxjavalibv2/dao/BoxObject;
.source "BoxOAuthToken.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IAuthData;


# static fields
.field public static final FIELD_ACCESS_TOKEN:Ljava/lang/String; = "access_token"

.field public static final FIELD_EXPIRES_IN:Ljava/lang/String; = "expires_in"

.field public static final FIELD_REFRESH_TOKEN:Ljava/lang/String; = "refresh_token"

.field public static final FIELD_TOKEN_TYPE:Ljava/lang/String; = "token_type"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 21
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxObject;)V

    .line 30
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 111
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 38
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Ljava/util/Map;)V

    .line 39
    return-void
.end method

.method private setAccessToken(Ljava/lang/String;)V
    .locals 1
    .param p1, "accessToken"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "access_token"
    .end annotation

    .prologue
    .line 55
    const-string v0, "access_token"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 56
    return-void
.end method

.method private setExpiresIn(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "expiresIn"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "expires_in"
    .end annotation

    .prologue
    .line 72
    const-string v0, "expires_in"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 73
    return-void
.end method

.method private setRefreshToken(Ljava/lang/String;)V
    .locals 1
    .param p1, "refreshToken"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "refresh_token"
    .end annotation

    .prologue
    .line 106
    const-string v0, "refresh_token"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    return-void
.end method

.method private setTokenType(Ljava/lang/String;)V
    .locals 1
    .param p1, "tokenType"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "token_type"
    .end annotation

    .prologue
    .line 89
    const-string v0, "token_type"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 90
    return-void
.end method


# virtual methods
.method public getAccessToken()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "access_token"
    .end annotation

    .prologue
    .line 46
    const-string v0, "access_token"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getExpiresIn()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "expires_in"
    .end annotation

    .prologue
    .line 63
    const-string v0, "expires_in"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getRefreshToken()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "refresh_token"
    .end annotation

    .prologue
    .line 97
    const-string v0, "refresh_token"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getTokenType()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "token_type"
    .end annotation

    .prologue
    .line 80
    const-string v0, "token_type"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxOAuthToken;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
