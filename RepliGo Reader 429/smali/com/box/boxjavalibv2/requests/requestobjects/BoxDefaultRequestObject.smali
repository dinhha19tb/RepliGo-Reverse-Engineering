.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.super Ljava/lang/Object;
.source "BoxDefaultRequestObject.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IBoxRequestObject;


# instance fields
.field private final fields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final jsonEntity:Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

.field private mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

.field private final queryParams:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->jsonEntity:Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->fields:Ljava/util/List;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->queryParams:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->headers:Ljava/util/Map;

    .line 33
    return-void
.end method


# virtual methods
.method public addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .locals 1
    .param p1, "field"    # Ljava/lang/String;

    .prologue
    .line 76
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getFields()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    return-object p0
.end method

.method public addFields(Ljava/util/List;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;"
        }
    .end annotation

    .prologue
    .line 89
    .local p1, "fields":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getFields()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 90
    return-object p0
.end method

.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 115
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->headers:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    return-object p0
.end method

.method public addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 102
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->queryParams:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    return-object p0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 161
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getEntity()Lorg/apache/http/HttpEntity;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 46
    :try_start_0
    new-instance v1, Lorg/apache/http/entity/StringEntity;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 48
    :catch_0
    move-exception v0

    .line 49
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v1, v0}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getFields()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 64
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->fields:Ljava/util/List;

    return-object v0
.end method

.method public getHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 121
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->headers:Ljava/util/Map;

    return-object v0
.end method

.method public getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->jsonEntity:Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    return-object v0
.end method

.method public getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    return-object v0
.end method

.method public getQueryParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 126
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->queryParams:Ljava/util/Map;

    return-object v0
.end method

.method public put(Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;)Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    .prologue
    .line 138
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;

    return-object v0
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 150
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->getJSONEntity()Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public setJSONParser(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V
    .locals 0
    .param p1, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .prologue
    .line 40
    iput-object p1, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->mParser:Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .line 41
    return-void
.end method

.method public setPage(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .locals 2
    .param p1, "limit"    # I
    .param p2, "offset"    # I

    .prologue
    .line 172
    const-string v0, "limit"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 173
    const-string v0, "offset"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 174
    return-object p0
.end method
