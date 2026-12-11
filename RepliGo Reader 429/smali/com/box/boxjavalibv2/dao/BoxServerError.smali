.class public Lcom/box/boxjavalibv2/dao/BoxServerError;
.super Lcom/box/boxjavalibv2/dao/BoxTypedObject;
.source "BoxServerError.java"


# static fields
.field public static final FIELD_CODE:Ljava/lang/String; = "code"

.field public static final FIELD_HELP_URL:Ljava/lang/String; = "help_url"

.field public static final FIELD_HTTP_STATUS_CODE:Ljava/lang/String; = "httpStatusCode"

.field public static final FIELD_MESSAGE:Ljava/lang/String; = "message"

.field public static final FIELD_REQUEST_ID:Ljava/lang/String; = "request_id"

.field public static final FIELD_STATUS:Ljava/lang/String; = "status"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>()V

    .line 21
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->ERROR:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->setType(Ljava/lang/String;)V

    .line 22
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxServerError;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxServerError;

    .prologue
    .line 30
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxTypedObject;)V

    .line 31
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
    .line 39
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;-><init>(Ljava/util/Map;)V

    .line 40
    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "code"
    .end annotation

    .prologue
    .line 66
    const-string v0, "code"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getHelpUrl()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "help_url"
    .end annotation

    .prologue
    .line 85
    const-string v0, "help_url"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getHttpStatusCode()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "httpStatusCode"
    .end annotation

    .prologue
    .line 154
    const-string v0, "httpStatusCode"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "message"
    .end annotation

    .prologue
    .line 104
    const-string v0, "message"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getRequestId()Ljava/lang/String;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "request_id"
    .end annotation

    .prologue
    .line 123
    const-string v0, "request_id"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "status"
    .end annotation

    .prologue
    .line 47
    const-string v0, "status"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method protected setCode(Ljava/lang/String;)V
    .locals 1
    .param p1, "code"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "code"
    .end annotation

    .prologue
    .line 77
    const-string v0, "code"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 78
    return-void
.end method

.method protected setHelpUrl(Ljava/lang/String;)V
    .locals 1
    .param p1, "helpUrl"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "help_url"
    .end annotation

    .prologue
    .line 96
    const-string v0, "help_url"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 97
    return-void
.end method

.method public setHttpStatusCode(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "statusCode"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "httpStatusCode"
    .end annotation

    .prologue
    .line 144
    const-string v0, "httpStatusCode"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 145
    return-void
.end method

.method protected setMessage(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "message"
    .end annotation

    .prologue
    .line 115
    const-string v0, "message"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 116
    return-void
.end method

.method protected setRequestId(Ljava/lang/String;)V
    .locals 1
    .param p1, "requestId"    # Ljava/lang/String;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "request_id"
    .end annotation

    .prologue
    .line 134
    const-string v0, "request_id"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 135
    return-void
.end method

.method protected setStatus(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "status"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "status"
    .end annotation

    .prologue
    .line 58
    const-string v0, "status"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 59
    return-void
.end method

.method public writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V
    .locals 2
    .param p1, "parcelWrapper"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;
    .param p2, "flags"    # I

    .prologue
    .line 159
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Writing BoxServerError to parcel is not supported!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
