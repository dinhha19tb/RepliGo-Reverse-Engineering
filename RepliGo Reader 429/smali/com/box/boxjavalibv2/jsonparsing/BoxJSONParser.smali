.class public Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;
.super Ljava/lang/Object;
.source "BoxJSONParser.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;


# instance fields
.field private final mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V
    .locals 10
    .param p1, "hub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    .prologue
    const/4 v2, 0x0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v1, Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-direct {v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;-><init>()V

    iput-object v1, p0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 28
    iget-object v1, p0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    sget-object v3, Lcom/fasterxml/jackson/annotation/JsonInclude$Include;->NON_NULL:Lcom/fasterxml/jackson/annotation/JsonInclude$Include;

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->setSerializationInclusion(Lcom/fasterxml/jackson/annotation/JsonInclude$Include;)Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 29
    iget-object v1, p0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    sget-object v3, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_NULL_FOR_PRIMITIVES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v1, v3, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 30
    iget-object v1, p0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    sget-object v3, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v1, v3, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 31
    invoke-static {}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->values()[Lcom/box/boxjavalibv2/dao/BoxResourceType;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    :goto_0
    if-lt v1, v4, :cond_0

    .line 34
    return-void

    .line 31
    :cond_0
    aget-object v0, v3, v1

    .line 32
    .local v0, "type":Lcom/box/boxjavalibv2/dao/BoxResourceType;
    iget-object v5, p0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const/4 v6, 0x1

    new-array v6, v6, [Lcom/fasterxml/jackson/databind/jsontype/NamedType;

    new-instance v7, Lcom/fasterxml/jackson/databind/jsontype/NamedType;

    invoke-interface {p1, v0}, Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;->getClass(Lcom/box/boxjavalibv2/dao/BoxResourceType;)Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lcom/fasterxml/jackson/databind/jsontype/NamedType;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    aput-object v7, v6, v2

    invoke-virtual {v5, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->registerSubtypes([Lcom/fasterxml/jackson/databind/jsontype/NamedType;)V

    .line 31
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method


# virtual methods
.method public convertBoxObjectToJSONString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .param p1, "object"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 73
    :try_start_0
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->getObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    .line 75
    :catch_0
    move-exception v0

    .line 76
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lcom/box/boxjavalibv2/exceptions/BoxJSONException;

    invoke-direct {v1, v0}, Lcom/box/boxjavalibv2/exceptions/BoxJSONException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public convertBoxObjectToJSONStringQuietly(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .param p1, "object"    # Ljava/lang/Object;

    .prologue
    .line 43
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->convertBoxObjectToJSONString(Ljava/lang/Object;)Ljava/lang/String;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxJSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 46
    :goto_0
    return-object v1

    .line 45
    :catch_0
    move-exception v0

    .line 46
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
    const/4 v1, 0x0

    goto :goto_0
.end method

.method protected getObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->mObjectMapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method public parseIntoBoxObject(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/InputStream;",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 83
    .local p2, "theClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :try_start_0
    new-instance v2, Lcom/fasterxml/jackson/core/JsonFactory;

    invoke-direct {v2}, Lcom/fasterxml/jackson/core/JsonFactory;-><init>()V

    .line 84
    .local v2, "jsonFactory":Lcom/fasterxml/jackson/core/JsonFactory;
    invoke-virtual {v2, p1}, Lcom/fasterxml/jackson/core/JsonFactory;->createJsonParser(Ljava/io/InputStream;)Lcom/fasterxml/jackson/core/JsonParser;

    move-result-object v1

    .line 85
    .local v1, "jp":Lcom/fasterxml/jackson/core/JsonParser;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->getObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v1, p2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Lcom/fasterxml/jackson/core/JsonParser;Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    return-object v3

    .line 87
    .end local v1    # "jp":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v2    # "jsonFactory":Lcom/fasterxml/jackson/core/JsonFactory;
    :catch_0
    move-exception v0

    .line 88
    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Lcom/box/boxjavalibv2/exceptions/BoxJSONException;

    invoke-direct {v3, v0}, Lcom/box/boxjavalibv2/exceptions/BoxJSONException;-><init>(Ljava/lang/Exception;)V

    throw v3
.end method

.method public parseIntoBoxObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 95
    .local p2, "theClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :try_start_0
    new-instance v2, Lcom/fasterxml/jackson/core/JsonFactory;

    invoke-direct {v2}, Lcom/fasterxml/jackson/core/JsonFactory;-><init>()V

    .line 96
    .local v2, "jsonFactory":Lcom/fasterxml/jackson/core/JsonFactory;
    invoke-virtual {v2, p1}, Lcom/fasterxml/jackson/core/JsonFactory;->createJsonParser(Ljava/lang/String;)Lcom/fasterxml/jackson/core/JsonParser;

    move-result-object v1

    .line 97
    .local v1, "jp":Lcom/fasterxml/jackson/core/JsonParser;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->getObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v1, p2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Lcom/fasterxml/jackson/core/JsonParser;Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    return-object v3

    .line 99
    .end local v1    # "jp":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v2    # "jsonFactory":Lcom/fasterxml/jackson/core/JsonFactory;
    :catch_0
    move-exception v0

    .line 100
    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Lcom/box/boxjavalibv2/exceptions/BoxJSONException;

    invoke-direct {v3, v0}, Lcom/box/boxjavalibv2/exceptions/BoxJSONException;-><init>(Ljava/lang/Exception;)V

    throw v3
.end method

.method public parseIntoBoxObjectQuietly(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/InputStream;",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .prologue
    .line 53
    .local p2, "theClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->parseIntoBoxObject(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxJSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 56
    :goto_0
    return-object v1

    .line 55
    :catch_0
    move-exception v0

    .line 56
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public parseIntoBoxObjectQuietly(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .prologue
    .line 63
    .local p2, "theClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;->parseIntoBoxObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/BoxJSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 66
    :goto_0
    return-object v1

    .line 65
    :catch_0
    move-exception v0

    .line 66
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
    const/4 v1, 0x0

    goto :goto_0
.end method
