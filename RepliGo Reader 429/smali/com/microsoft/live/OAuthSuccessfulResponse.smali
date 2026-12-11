.class Lcom/microsoft/live/OAuthSuccessfulResponse;
.super Ljava/lang/Object;
.source "OAuthSuccessfulResponse.java"

# interfaces
.implements Lcom/microsoft/live/OAuthResponse;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final UNINITIALIZED:I = -0x1


# instance fields
.field private final accessToken:Ljava/lang/String;

.field private final authenticationToken:Ljava/lang/String;

.field private final expiresIn:I

.field private final refreshToken:Ljava/lang/String;

.field private final scope:Ljava/lang/String;

.field private final tokenType:Lcom/microsoft/live/OAuth$TokenType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-class v0, Lcom/microsoft/live/OAuthSuccessfulResponse;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/OAuthSuccessfulResponse;->$assertionsDisabled:Z

    .line 74
    return-void

    .line 21
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private constructor <init>(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .prologue
    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->access$0(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->accessToken:Ljava/lang/String;

    .line 240
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->access$1(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->authenticationToken:Ljava/lang/String;

    .line 241
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->access$2(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Lcom/microsoft/live/OAuth$TokenType;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->tokenType:Lcom/microsoft/live/OAuth$TokenType;

    .line 242
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->access$3(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->refreshToken:Ljava/lang/String;

    .line 243
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->access$4(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)I

    move-result v0

    iput v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->expiresIn:I

    .line 244
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->access$5(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->scope:Ljava/lang/String;

    .line 245
    return-void
.end method

.method synthetic constructor <init>(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;Lcom/microsoft/live/OAuthSuccessfulResponse;)V
    .locals 0

    .prologue
    .line 238
    invoke-direct {p0, p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;-><init>(Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;)V

    return-void
.end method

.method public static createFromFragment(Ljava/util/Map;)Lcom/microsoft/live/OAuthSuccessfulResponse;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/microsoft/live/OAuthSuccessfulResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveAuthException;
        }
    .end annotation

    .prologue
    .line 78
    .local p0, "fragmentParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v9, "access_token"

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 79
    .local v0, "accessToken":Ljava/lang/String;
    const-string v9, "token_type"

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 82
    .local v8, "tokenTypeString":Ljava/lang/String;
    sget-boolean v9, Lcom/microsoft/live/OAuthSuccessfulResponse;->$assertionsDisabled:Z

    if-nez v9, :cond_0

    if-nez v0, :cond_0

    new-instance v9, Ljava/lang/AssertionError;

    invoke-direct {v9}, Ljava/lang/AssertionError;-><init>()V

    throw v9

    .line 83
    :cond_0
    sget-boolean v9, Lcom/microsoft/live/OAuthSuccessfulResponse;->$assertionsDisabled:Z

    if-nez v9, :cond_1

    if-nez v8, :cond_1

    new-instance v9, Ljava/lang/AssertionError;

    invoke-direct {v9}, Ljava/lang/AssertionError;-><init>()V

    throw v9

    .line 87
    :cond_1
    :try_start_0
    invoke-virtual {v8}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/microsoft/live/OAuth$TokenType;->valueOf(Ljava/lang/String;)Lcom/microsoft/live/OAuth$TokenType;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 93
    .local v7, "tokenType":Lcom/microsoft/live/OAuth$TokenType;
    new-instance v2, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    invoke-direct {v2, v0, v7}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;-><init>(Ljava/lang/String;Lcom/microsoft/live/OAuth$TokenType;)V

    .line 95
    .local v2, "builder":Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    const-string v9, "authentication_token"

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 96
    .local v1, "authenticationToken":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 97
    invoke-virtual {v2, v1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->authenticationToken(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 100
    :cond_2
    const-string v9, "expires_in"

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 101
    .local v5, "expiresInString":Ljava/lang/String;
    if-eqz v5, :cond_3

    .line 104
    :try_start_1
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v4

    .line 109
    .local v4, "expiresIn":I
    invoke-virtual {v2, v4}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->expiresIn(I)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 112
    .end local v4    # "expiresIn":I
    :cond_3
    const-string v9, "scope"

    invoke-interface {p0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 113
    .local v6, "scope":Ljava/lang/String;
    if-eqz v6, :cond_4

    .line 114
    invoke-virtual {v2, v6}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->scope(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 117
    :cond_4
    invoke-virtual {v2}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->build()Lcom/microsoft/live/OAuthSuccessfulResponse;

    move-result-object v9

    return-object v9

    .line 88
    .end local v1    # "authenticationToken":Ljava/lang/String;
    .end local v2    # "builder":Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .end local v5    # "expiresInString":Ljava/lang/String;
    .end local v6    # "scope":Ljava/lang/String;
    .end local v7    # "tokenType":Lcom/microsoft/live/OAuth$TokenType;
    :catch_0
    move-exception v3

    .line 89
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 105
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    .restart local v1    # "authenticationToken":Ljava/lang/String;
    .restart local v2    # "builder":Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .restart local v5    # "expiresInString":Ljava/lang/String;
    .restart local v7    # "tokenType":Lcom/microsoft/live/OAuth$TokenType;
    :catch_1
    move-exception v3

    .line 106
    .local v3, "e":Ljava/lang/NumberFormatException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9
.end method

.method public static createFromJson(Lorg/json/JSONObject;)Lcom/microsoft/live/OAuthSuccessfulResponse;
    .locals 11
    .param p0, "response"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveAuthException;
        }
    .end annotation

    .prologue
    .line 130
    sget-boolean v9, Lcom/microsoft/live/OAuthSuccessfulResponse;->$assertionsDisabled:Z

    if-nez v9, :cond_0

    invoke-static {p0}, Lcom/microsoft/live/OAuthSuccessfulResponse;->validOAuthSuccessfulResponse(Lorg/json/JSONObject;)Z

    move-result v9

    if-nez v9, :cond_0

    new-instance v9, Ljava/lang/AssertionError;

    invoke-direct {v9}, Ljava/lang/AssertionError;-><init>()V

    throw v9

    .line 134
    :cond_0
    :try_start_0
    const-string v9, "access_token"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 141
    .local v0, "accessToken":Ljava/lang/String;
    :try_start_1
    const-string v9, "token_type"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v8

    .line 148
    .local v8, "tokenTypeString":Ljava/lang/String;
    :try_start_2
    invoke-virtual {v8}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/microsoft/live/OAuth$TokenType;->valueOf(Ljava/lang/String;)Lcom/microsoft/live/OAuth$TokenType;
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_3

    move-result-object v7

    .line 155
    .local v7, "tokenType":Lcom/microsoft/live/OAuth$TokenType;
    new-instance v2, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    invoke-direct {v2, v0, v7}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;-><init>(Ljava/lang/String;Lcom/microsoft/live/OAuth$TokenType;)V

    .line 157
    .local v2, "builder":Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    const-string v9, "authentication_token"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 160
    :try_start_3
    const-string v9, "authentication_token"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_4

    move-result-object v1

    .line 164
    .local v1, "authenticationToken":Ljava/lang/String;
    invoke-virtual {v2, v1}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->authenticationToken(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 167
    .end local v1    # "authenticationToken":Ljava/lang/String;
    :cond_1
    const-string v9, "refresh_token"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 170
    :try_start_4
    const-string v9, "refresh_token"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_5

    move-result-object v5

    .line 174
    .local v5, "refreshToken":Ljava/lang/String;
    invoke-virtual {v2, v5}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->refreshToken(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 177
    .end local v5    # "refreshToken":Ljava/lang/String;
    :cond_2
    const-string v9, "expires_in"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 180
    :try_start_5
    const-string v9, "expires_in"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_6

    move-result v4

    .line 184
    .local v4, "expiresIn":I
    invoke-virtual {v2, v4}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->expiresIn(I)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 187
    .end local v4    # "expiresIn":I
    :cond_3
    const-string v9, "scope"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 190
    :try_start_6
    const-string v9, "scope"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_7

    move-result-object v6

    .line 194
    .local v6, "scope":Ljava/lang/String;
    invoke-virtual {v2, v6}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->scope(Ljava/lang/String;)Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;

    .line 197
    .end local v6    # "scope":Ljava/lang/String;
    :cond_4
    invoke-virtual {v2}, Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;->build()Lcom/microsoft/live/OAuthSuccessfulResponse;

    move-result-object v9

    return-object v9

    .line 135
    .end local v0    # "accessToken":Ljava/lang/String;
    .end local v2    # "builder":Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .end local v7    # "tokenType":Lcom/microsoft/live/OAuth$TokenType;
    .end local v8    # "tokenTypeString":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 136
    .local v3, "e":Lorg/json/JSONException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 142
    .end local v3    # "e":Lorg/json/JSONException;
    .restart local v0    # "accessToken":Ljava/lang/String;
    :catch_1
    move-exception v3

    .line 143
    .restart local v3    # "e":Lorg/json/JSONException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 149
    .end local v3    # "e":Lorg/json/JSONException;
    .restart local v8    # "tokenTypeString":Ljava/lang/String;
    :catch_2
    move-exception v3

    .line 150
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 151
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    :catch_3
    move-exception v3

    .line 152
    .local v3, "e":Ljava/lang/NullPointerException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 161
    .end local v3    # "e":Ljava/lang/NullPointerException;
    .restart local v2    # "builder":Lcom/microsoft/live/OAuthSuccessfulResponse$Builder;
    .restart local v7    # "tokenType":Lcom/microsoft/live/OAuth$TokenType;
    :catch_4
    move-exception v3

    .line 162
    .local v3, "e":Lorg/json/JSONException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured on the client during the operation."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 171
    .end local v3    # "e":Lorg/json/JSONException;
    :catch_5
    move-exception v3

    .line 172
    .restart local v3    # "e":Lorg/json/JSONException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured on the client during the operation."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 181
    .end local v3    # "e":Lorg/json/JSONException;
    :catch_6
    move-exception v3

    .line 182
    .restart local v3    # "e":Lorg/json/JSONException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured on the client during the operation."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9

    .line 191
    .end local v3    # "e":Lorg/json/JSONException;
    :catch_7
    move-exception v3

    .line 192
    .restart local v3    # "e":Lorg/json/JSONException;
    new-instance v9, Lcom/microsoft/live/LiveAuthException;

    const-string v10, "An error occured on the client during the operation."

    invoke-direct {v9, v10, v3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v9
.end method

.method public static validOAuthSuccessfulResponse(Lorg/json/JSONObject;)Z
    .locals 1
    .param p0, "response"    # Lorg/json/JSONObject;

    .prologue
    .line 206
    const-string v0, "access_token"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    const-string v0, "token_type"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 206
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public accept(Lcom/microsoft/live/OAuthResponseVisitor;)V
    .locals 0
    .param p1, "visitor"    # Lcom/microsoft/live/OAuthResponseVisitor;

    .prologue
    .line 249
    invoke-interface {p1, p0}, Lcom/microsoft/live/OAuthResponseVisitor;->visit(Lcom/microsoft/live/OAuthSuccessfulResponse;)V

    .line 250
    return-void
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthenticationToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 257
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->authenticationToken:Ljava/lang/String;

    return-object v0
.end method

.method public getExpiresIn()I
    .locals 1

    .prologue
    .line 261
    iget v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->expiresIn:I

    return v0
.end method

.method public getRefreshToken()Ljava/lang/String;
    .locals 1

    .prologue
    .line 265
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->refreshToken:Ljava/lang/String;

    return-object v0
.end method

.method public getScope()Ljava/lang/String;
    .locals 1

    .prologue
    .line 269
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->scope:Ljava/lang/String;

    return-object v0
.end method

.method public getTokenType()Lcom/microsoft/live/OAuth$TokenType;
    .locals 1

    .prologue
    .line 273
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->tokenType:Lcom/microsoft/live/OAuth$TokenType;

    return-object v0
.end method

.method public hasAuthenticationToken()Z
    .locals 1

    .prologue
    .line 277
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->authenticationToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->authenticationToken:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasExpiresIn()Z
    .locals 2

    .prologue
    .line 281
    iget v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->expiresIn:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasRefreshToken()Z
    .locals 1

    .prologue
    .line 285
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->refreshToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->refreshToken:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasScope()Z
    .locals 1

    .prologue
    .line 289
    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->scope:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->scope:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 294
    const-string v0, "OAuthSuccessfulResponse [accessToken=%s, authenticationToken=%s, tokenType=%s, refreshToken=%s, expiresIn=%s, scope=%s]"

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 295
    iget-object v3, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->accessToken:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    .line 296
    iget-object v3, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->authenticationToken:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    .line 297
    iget-object v3, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->tokenType:Lcom/microsoft/live/OAuth$TokenType;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    .line 298
    iget-object v3, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->refreshToken:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x4

    .line 299
    iget v3, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->expiresIn:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x5

    .line 300
    iget-object v3, p0, Lcom/microsoft/live/OAuthSuccessfulResponse;->scope:Ljava/lang/String;

    aput-object v3, v1, v2

    .line 294
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
