.class Lcom/microsoft/live/OAuthErrorResponse;
.super Ljava/lang/Object;
.source "OAuthErrorResponse.java"

# interfaces
.implements Lcom/microsoft/live/OAuthResponse;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/OAuthErrorResponse$Builder;
    }
.end annotation


# instance fields
.field private final error:Lcom/microsoft/live/OAuth$ErrorType;

.field private final errorDescription:Ljava/lang/String;

.field private final errorUri:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/microsoft/live/OAuthErrorResponse$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/microsoft/live/OAuthErrorResponse$Builder;

    .prologue
    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    invoke-static {p1}, Lcom/microsoft/live/OAuthErrorResponse$Builder;->access$0(Lcom/microsoft/live/OAuthErrorResponse$Builder;)Lcom/microsoft/live/OAuth$ErrorType;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse;->error:Lcom/microsoft/live/OAuth$ErrorType;

    .line 135
    invoke-static {p1}, Lcom/microsoft/live/OAuthErrorResponse$Builder;->access$1(Lcom/microsoft/live/OAuthErrorResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse;->errorDescription:Ljava/lang/String;

    .line 136
    invoke-static {p1}, Lcom/microsoft/live/OAuthErrorResponse$Builder;->access$2(Lcom/microsoft/live/OAuthErrorResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse;->errorUri:Ljava/lang/String;

    .line 137
    return-void
.end method

.method synthetic constructor <init>(Lcom/microsoft/live/OAuthErrorResponse$Builder;Lcom/microsoft/live/OAuthErrorResponse;)V
    .locals 0

    .prologue
    .line 133
    invoke-direct {p0, p1}, Lcom/microsoft/live/OAuthErrorResponse;-><init>(Lcom/microsoft/live/OAuthErrorResponse$Builder;)V

    return-void
.end method

.method public static createFromJson(Lorg/json/JSONObject;)Lcom/microsoft/live/OAuthErrorResponse;
    .locals 8
    .param p0, "response"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveAuthException;
        }
    .end annotation

    .prologue
    .line 64
    :try_start_0
    const-string v6, "error"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 71
    .local v4, "errorString":Ljava/lang/String;
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/microsoft/live/OAuth$ErrorType;->valueOf(Ljava/lang/String;)Lcom/microsoft/live/OAuth$ErrorType;
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v2

    .line 78
    .local v2, "error":Lcom/microsoft/live/OAuth$ErrorType;
    new-instance v0, Lcom/microsoft/live/OAuthErrorResponse$Builder;

    invoke-direct {v0, v2}, Lcom/microsoft/live/OAuthErrorResponse$Builder;-><init>(Lcom/microsoft/live/OAuth$ErrorType;)V

    .line 79
    .local v0, "builder":Lcom/microsoft/live/OAuthErrorResponse$Builder;
    const-string v6, "error_description"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 82
    :try_start_2
    const-string v6, "error_description"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3

    move-result-object v3

    .line 86
    .local v3, "errorDescription":Ljava/lang/String;
    invoke-virtual {v0, v3}, Lcom/microsoft/live/OAuthErrorResponse$Builder;->errorDescription(Ljava/lang/String;)Lcom/microsoft/live/OAuthErrorResponse$Builder;

    .line 89
    .end local v3    # "errorDescription":Ljava/lang/String;
    :cond_0
    const-string v6, "error_uri"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 92
    :try_start_3
    const-string v6, "error_uri"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_4

    move-result-object v5

    .line 96
    .local v5, "errorUri":Ljava/lang/String;
    invoke-virtual {v0, v5}, Lcom/microsoft/live/OAuthErrorResponse$Builder;->errorUri(Ljava/lang/String;)Lcom/microsoft/live/OAuthErrorResponse$Builder;

    .line 99
    .end local v5    # "errorUri":Ljava/lang/String;
    :cond_1
    invoke-virtual {v0}, Lcom/microsoft/live/OAuthErrorResponse$Builder;->build()Lcom/microsoft/live/OAuthErrorResponse;

    move-result-object v6

    return-object v6

    .line 65
    .end local v0    # "builder":Lcom/microsoft/live/OAuthErrorResponse$Builder;
    .end local v2    # "error":Lcom/microsoft/live/OAuth$ErrorType;
    .end local v4    # "errorString":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 66
    .local v1, "e":Lorg/json/JSONException;
    new-instance v6, Lcom/microsoft/live/LiveAuthException;

    const-string v7, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v6, v7, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6

    .line 72
    .end local v1    # "e":Lorg/json/JSONException;
    .restart local v4    # "errorString":Ljava/lang/String;
    :catch_1
    move-exception v1

    .line 73
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    new-instance v6, Lcom/microsoft/live/LiveAuthException;

    const-string v7, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v6, v7, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6

    .line 74
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_2
    move-exception v1

    .line 75
    .local v1, "e":Ljava/lang/NullPointerException;
    new-instance v6, Lcom/microsoft/live/LiveAuthException;

    const-string v7, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v6, v7, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6

    .line 83
    .end local v1    # "e":Ljava/lang/NullPointerException;
    .restart local v0    # "builder":Lcom/microsoft/live/OAuthErrorResponse$Builder;
    .restart local v2    # "error":Lcom/microsoft/live/OAuth$ErrorType;
    :catch_3
    move-exception v1

    .line 84
    .local v1, "e":Lorg/json/JSONException;
    new-instance v6, Lcom/microsoft/live/LiveAuthException;

    const-string v7, "An error occured on the client during the operation."

    invoke-direct {v6, v7, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6

    .line 93
    .end local v1    # "e":Lorg/json/JSONException;
    :catch_4
    move-exception v1

    .line 94
    .restart local v1    # "e":Lorg/json/JSONException;
    new-instance v6, Lcom/microsoft/live/LiveAuthException;

    const-string v7, "An error occured on the client during the operation."

    invoke-direct {v6, v7, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6
.end method

.method public static validOAuthErrorResponse(Lorg/json/JSONObject;)Z
    .locals 1
    .param p0, "response"    # Lorg/json/JSONObject;

    .prologue
    .line 107
    const-string v0, "error"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public accept(Lcom/microsoft/live/OAuthResponseVisitor;)V
    .locals 0
    .param p1, "visitor"    # Lcom/microsoft/live/OAuthResponseVisitor;

    .prologue
    .line 141
    invoke-interface {p1, p0}, Lcom/microsoft/live/OAuthResponseVisitor;->visit(Lcom/microsoft/live/OAuthErrorResponse;)V

    .line 142
    return-void
.end method

.method public getError()Lcom/microsoft/live/OAuth$ErrorType;
    .locals 1

    .prologue
    .line 149
    iget-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse;->error:Lcom/microsoft/live/OAuth$ErrorType;

    return-object v0
.end method

.method public getErrorDescription()Ljava/lang/String;
    .locals 1

    .prologue
    .line 157
    iget-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse;->errorDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getErrorUri()Ljava/lang/String;
    .locals 1

    .prologue
    .line 165
    iget-object v0, p0, Lcom/microsoft/live/OAuthErrorResponse;->errorUri:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 170
    const-string v0, "OAuthErrorResponse [error=%s, errorDescription=%s, errorUri=%s]"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 171
    iget-object v3, p0, Lcom/microsoft/live/OAuthErrorResponse;->error:Lcom/microsoft/live/OAuth$ErrorType;

    invoke-virtual {v3}, Lcom/microsoft/live/OAuth$ErrorType;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/microsoft/live/OAuthErrorResponse;->errorDescription:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/microsoft/live/OAuthErrorResponse;->errorUri:Ljava/lang/String;

    aput-object v3, v1, v2

    .line 170
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
