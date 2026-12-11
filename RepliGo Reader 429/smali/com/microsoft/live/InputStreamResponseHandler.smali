.class final enum Lcom/microsoft/live/InputStreamResponseHandler;
.super Ljava/lang/Enum;
.source "InputStreamResponseHandler.java"

# interfaces
.implements Lorg/apache/http/client/ResponseHandler;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/microsoft/live/InputStreamResponseHandler;",
        ">;",
        "Lorg/apache/http/client/ResponseHandler",
        "<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/microsoft/live/InputStreamResponseHandler;

.field public static final enum INSTANCE:Lcom/microsoft/live/InputStreamResponseHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 24
    new-instance v0, Lcom/microsoft/live/InputStreamResponseHandler;

    const-string v1, "INSTANCE"

    invoke-direct {v0, v1, v2}, Lcom/microsoft/live/InputStreamResponseHandler;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/microsoft/live/InputStreamResponseHandler;->INSTANCE:Lcom/microsoft/live/InputStreamResponseHandler;

    .line 23
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/microsoft/live/InputStreamResponseHandler;

    sget-object v1, Lcom/microsoft/live/InputStreamResponseHandler;->INSTANCE:Lcom/microsoft/live/InputStreamResponseHandler;

    aput-object v1, v0, v2

    sput-object v0, Lcom/microsoft/live/InputStreamResponseHandler;->ENUM$VALUES:[Lcom/microsoft/live/InputStreamResponseHandler;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/microsoft/live/InputStreamResponseHandler;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/microsoft/live/InputStreamResponseHandler;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/InputStreamResponseHandler;

    return-object v0
.end method

.method public static values()[Lcom/microsoft/live/InputStreamResponseHandler;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/microsoft/live/InputStreamResponseHandler;->ENUM$VALUES:[Lcom/microsoft/live/InputStreamResponseHandler;

    array-length v1, v0

    new-array v2, v1, [Lcom/microsoft/live/InputStreamResponseHandler;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public handleResponse(Lorg/apache/http/HttpResponse;)Ljava/io/InputStream;
    .locals 6
    .param p1, "response"    # Lorg/apache/http/HttpResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/http/client/ClientProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 29
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    .line 30
    .local v0, "entity":Lorg/apache/http/HttpEntity;
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v2

    .line 31
    .local v2, "statusLine":Lorg/apache/http/StatusLine;
    invoke-interface {v2}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v4

    div-int/lit8 v4, v4, 0x64

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    const/4 v3, 0x1

    .line 32
    .local v3, "successfulResponse":Z
    :goto_0
    if-nez v3, :cond_1

    .line 36
    invoke-static {v0}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v1

    .line 37
    .local v1, "responseBody":Ljava/lang/String;
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 31
    .end local v1    # "responseBody":Ljava/lang/String;
    .end local v3    # "successfulResponse":Z
    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    .line 40
    .restart local v3    # "successfulResponse":Z
    :cond_1
    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v4

    return-object v4
.end method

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
    invoke-virtual {p0, p1}, Lcom/microsoft/live/InputStreamResponseHandler;->handleResponse(Lorg/apache/http/HttpResponse;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
