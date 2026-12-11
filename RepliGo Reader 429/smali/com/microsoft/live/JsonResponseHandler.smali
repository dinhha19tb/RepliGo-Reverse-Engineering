.class final enum Lcom/microsoft/live/JsonResponseHandler;
.super Ljava/lang/Enum;
.source "JsonResponseHandler.java"

# interfaces
.implements Lorg/apache/http/client/ResponseHandler;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/JsonResponseHandler;",
        ">;",
        "Lorg/apache/http/client/ResponseHandler",
        "<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/JsonResponseHandler;

.field public static final enum INSTANCE:Lcom/microsoft/live/JsonResponseHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 26
    new-instance v0, Lcom/microsoft/live/JsonResponseHandler;

    const-string v1, "INSTANCE"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/JsonResponseHandler;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/JsonResponseHandler;->INSTANCE:Lcom/microsoft/live/JsonResponseHandler;

    .line 25
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/microsoft/live/JsonResponseHandler;

    sget-object v1, Lcom/microsoft/live/JsonResponseHandler;->INSTANCE:Lcom/microsoft/live/JsonResponseHandler;

    aput-object v1, v0, v2

    sput-object v0, Lcom/microsoft/live/JsonResponseHandler;->ENUM$VALUES:[Lcom/microsoft/live/JsonResponseHandler;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/JsonResponseHandler;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/JsonResponseHandler;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/JsonResponseHandler;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/JsonResponseHandler;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/JsonResponseHandler;->ENUM$VALUES:[Lcom/microsoft/live/JsonResponseHandler;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/JsonResponseHandler;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public bridge synthetic handleResponse(Lorg/apache/http/HttpResponse;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/microsoft/live/JsonResponseHandler;->handleResponse(Lorg/apache/http/HttpResponse;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public handleResponse(Lorg/apache/http/HttpResponse;)Lorg/json/JSONObject;
    .locals 5
    .param p1, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 31
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v1

    .line 33
    .local v1, "entity":Lorg/apache/http/HttpEntity;
    if-eqz v1, :cond_0

    .line 34
    invoke-static {v1}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v2

    .line 39
    .local v2, "stringResponse":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 40
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 44
    .end local v2    # "stringResponse":Ljava/lang/String;
    :goto_0
    return-object v3

    .line 36
    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    .line 44
    .restart local v2    # "stringResponse":Ljava/lang/String;
    :cond_1
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 45
    :catch_0
    move-exception v0

    .line 46
    .local v0, "e":Lorg/json/JSONException;
    new-instance v3, Ljava/io/IOException;

    invoke-virtual {v0}, Lorg/json/JSONException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method
