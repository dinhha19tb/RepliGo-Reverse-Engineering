.class public Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;
.super Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;
.source "PreviewResponseParser.java"


# static fields
.field private static final DELIM_LINKS:Ljava/lang/String; = ","

.field private static final DELIM_LINK_PARAM:Ljava/lang/String; = ";"

.field private static final FIRST:Ljava/lang/String; = "first"

.field private static final HEADER_LINK:Ljava/lang/String; = "Link"

.field private static final LAST:Ljava/lang/String; = "last"

.field private static final PAGE:Ljava/lang/String; = "page"

.field private static final REL:Ljava/lang/String; = "rel"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;-><init>()V

    return-void
.end method

.method private extraParses(Lcom/box/boxjavalibv2/dao/BoxPreview;Lcom/box/restclientv2/responses/DefaultBoxResponse;)V
    .locals 17
    .param p1, "preview"    # Lcom/box/boxjavalibv2/dao/BoxPreview;
    .param p2, "response"    # Lcom/box/restclientv2/responses/DefaultBoxResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 38
    invoke-virtual/range {p2 .. p2}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->getHttpResponse()Lorg/apache/http/HttpResponse;

    move-result-object v13

    const-string v14, "Link"

    invoke-interface {v13, v14}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v3

    .line 39
    .local v3, "header":Lorg/apache/http/Header;
    if-nez v3, :cond_1

    .line 86
    :cond_0
    return-void

    .line 42
    :cond_1
    invoke-interface {v3}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v7

    .line 43
    .local v7, "linkHeader":Ljava/lang/String;
    if-eqz v7, :cond_0

    .line 44
    const-string v13, ","

    invoke-virtual {v7, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 45
    .local v9, "links":[Ljava/lang/String;
    array-length v14, v9

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v14, :cond_0

    aget-object v6, v9, v13

    .line 46
    .local v6, "link":Ljava/lang/String;
    const-string v15, ";"

    invoke-virtual {v6, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 47
    .local v12, "segments":[Ljava/lang/String;
    array-length v15, v12

    const/16 v16, 0x2

    move/from16 v0, v16

    if-ge v15, v0, :cond_3

    .line 45
    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 50
    :cond_3
    const/4 v15, 0x0

    aget-object v15, v12, v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 51
    .local v8, "linkPart":Ljava/lang/String;
    const-string v15, "<"

    invoke-virtual {v8, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2

    const-string v15, ">"

    invoke-virtual {v8, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 53
    const/4 v15, 0x1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    move/from16 v0, v16

    invoke-virtual {v8, v15, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 55
    const/4 v4, 0x1

    .local v4, "i":I
    :goto_1
    array-length v15, v12

    if-ge v4, v15, :cond_2

    .line 56
    aget-object v15, v12, v4

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    const-string v16, "="

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 57
    .local v10, "rel":[Ljava/lang/String;
    array-length v15, v10

    const/16 v16, 0x2

    move/from16 v0, v16

    if-lt v15, v0, :cond_4

    const-string v15, "rel"

    const/16 v16, 0x0

    aget-object v16, v10, v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_5

    .line 55
    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 60
    :cond_5
    const/4 v15, 0x1

    aget-object v11, v10, v15

    .line 61
    .local v11, "relValue":Ljava/lang/String;
    const-string v15, "\""

    invoke-virtual {v11, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_6

    const-string v15, "\""

    invoke-virtual {v11, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_6

    .line 62
    const/4 v15, 0x1

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    move/from16 v0, v16

    invoke-virtual {v11, v15, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    .line 65
    :cond_6
    :try_start_0
    const-string v15, "first"

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_8

    .line 66
    const-string v15, "page"

    move-object/from16 v0, p0

    invoke-direct {v0, v8, v15}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;->getQueryIntValue(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 67
    .local v2, "fPage":I
    const/4 v15, 0x1

    if-ge v2, v15, :cond_7

    .line 68
    const/4 v2, 0x1

    .line 70
    :cond_7
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v0, p1

    invoke-virtual {v0, v15}, Lcom/box/boxjavalibv2/dao/BoxPreview;->setFirstPage(Ljava/lang/Integer;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 80
    .end local v2    # "fPage":I
    :catch_0
    move-exception v1

    .line 81
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v13, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v13, v1}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v13

    .line 72
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_8
    :try_start_1
    const-string v15, "last"

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_4

    .line 73
    const-string v15, "page"

    move-object/from16 v0, p0

    invoke-direct {v0, v8, v15}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;->getQueryIntValue(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 74
    .local v5, "lPage":I
    const/4 v15, 0x1

    if-ge v5, v15, :cond_9

    .line 75
    const/4 v5, 0x1

    .line 77
    :cond_9
    move-object/from16 v0, p1

    invoke-virtual {v0, v5}, Lcom/box/boxjavalibv2/dao/BoxPreview;->setLastPage(I)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method

.method private getQueryIntValue(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 89
    const/4 v2, -0x1

    .line 92
    .local v2, "result":I
    :try_start_0
    new-instance v3, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    invoke-direct {v3, p1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;-><init>(Ljava/lang/String;)V

    .line 93
    .local v3, "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    invoke-virtual {v3}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->getQueryParams()Ljava/util/List;

    move-result-object v1

    .line 94
    .local v1, "queries":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 103
    .end local v1    # "queries":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .end local v3    # "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    :goto_0
    return v2

    .line 94
    .restart local v1    # "queries":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .restart local v3    # "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/NameValuePair;

    .line 95
    .local v0, "pair":Lorg/apache/http/NameValuePair;
    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 96
    invoke-interface {v0}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 97
    goto :goto_0

    .line 101
    .end local v0    # "pair":Lorg/apache/http/NameValuePair;
    .end local v1    # "queries":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .end local v3    # "ub":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    :catch_0
    move-exception v4

    goto :goto_0
.end method


# virtual methods
.method public parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Lcom/box/boxjavalibv2/dao/BoxPreview;
    .locals 2
    .param p1, "response"    # Lcom/box/restclientv2/interfaces/IBoxResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 31
    new-instance v0, Lcom/box/boxjavalibv2/dao/BoxPreview;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/dao/BoxPreview;-><init>()V

    .line 32
    .local v0, "preview":Lcom/box/boxjavalibv2/dao/BoxPreview;
    invoke-super {p0, p1}, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/dao/BoxPreview;->setContent(Ljava/io/InputStream;)V

    .line 33
    check-cast p1, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .end local p1    # "response":Lcom/box/restclientv2/interfaces/IBoxResponse;
    invoke-direct {p0, v0, p1}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;->extraParses(Lcom/box/boxjavalibv2/dao/BoxPreview;Lcom/box/restclientv2/responses/DefaultBoxResponse;)V

    .line 34
    return-object v0
.end method

.method public bridge synthetic parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Lcom/box/boxjavalibv2/dao/BoxPreview;

    move-result-object v0

    return-object v0
.end method
