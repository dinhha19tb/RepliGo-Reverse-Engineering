.class public Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
.super Ljava/lang/Object;
.source "HttpClientURIBuilder.java"


# instance fields
.field private encodedAuthority:Ljava/lang/String;

.field private encodedFragment:Ljava/lang/String;

.field private encodedPath:Ljava/lang/String;

.field private encodedQuery:Ljava/lang/String;

.field private encodedSchemeSpecificPart:Ljava/lang/String;

.field private encodedUserInfo:Ljava/lang/String;

.field private fragment:Ljava/lang/String;

.field private host:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private port:I

.field private queryParams:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;"
        }
    .end annotation
.end field

.field private scheme:Ljava/lang/String;

.field private userInfo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, -0x1

    iput v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->port:I

    .line 53
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "string"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->digestURI(Ljava/net/URI;)V

    .line 66
    return-void
.end method

.method public constructor <init>(Ljava/net/URI;)V
    .locals 0
    .param p1, "uri"    # Ljava/net/URI;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    invoke-direct {p0, p1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->digestURI(Ljava/net/URI;)V

    .line 77
    return-void
.end method

.method private buildString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->scheme:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 96
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->scheme:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    :cond_0
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 99
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedFragment:Ljava/lang/String;

    if-eqz v1, :cond_c

    .line 137
    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedFragment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 102
    :cond_3
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedAuthority:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 103
    const-string v1, "//"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedAuthority:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    :cond_4
    :goto_2
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedPath:Ljava/lang/String;

    if-eqz v1, :cond_a

    .line 124
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->normalizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    :cond_5
    :goto_3
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    if-eqz v1, :cond_b

    .line 130
    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 105
    :cond_6
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 106
    const-string v1, "//"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedUserInfo:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 108
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedUserInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    :cond_7
    :goto_4
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    invoke-static {v1}, Lorg/apache/http/conn/util/InetAddressUtils;->isIPv6Address(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 114
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    :goto_5
    iget v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->port:I

    if-ltz v1, :cond_4

    .line 120
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->port:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 110
    :cond_8
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->userInfo:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 111
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->userInfo:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodeUserInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 117
    :cond_9
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 126
    :cond_a
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->path:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 127
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->path:Ljava/lang/String;

    invoke-static {v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->normalizePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 132
    :cond_b
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 133
    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodeQuery(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 139
    :cond_c
    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->fragment:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 140
    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->fragment:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodeFragment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1
.end method

.method private digestURI(Ljava/net/URI;)V
    .locals 2
    .param p1, "uri"    # Ljava/net/URI;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 146
    invoke-virtual {p1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->scheme:Ljava/lang/String;

    .line 147
    invoke-virtual {p1}, Ljava/net/URI;->getRawSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 148
    invoke-virtual {p1}, Ljava/net/URI;->getRawAuthority()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedAuthority:Ljava/lang/String;

    .line 149
    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    .line 150
    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v0

    iput v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->port:I

    .line 151
    invoke-virtual {p1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedUserInfo:Ljava/lang/String;

    .line 152
    invoke-virtual {p1}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->userInfo:Ljava/lang/String;

    .line 153
    invoke-virtual {p1}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedPath:Ljava/lang/String;

    .line 154
    invoke-virtual {p1}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->path:Ljava/lang/String;

    .line 155
    invoke-virtual {p1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    .line 156
    invoke-virtual {p1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/box/restclientv2/httpclientsupport/HttpClientConsts;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->parseQuery(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    .line 157
    invoke-virtual {p1}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedFragment:Ljava/lang/String;

    .line 158
    invoke-virtual {p1}, Ljava/net/URI;->getFragment()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->fragment:Ljava/lang/String;

    .line 159
    return-void
.end method

.method private encodeFragment(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "fragment"    # Ljava/lang/String;

    .prologue
    .line 174
    sget-object v0, Lcom/box/restclientv2/httpclientsupport/HttpClientConsts;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURLEncodedUtils;->encFragment(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private encodePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 166
    sget-object v0, Lcom/box/restclientv2/httpclientsupport/HttpClientConsts;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURLEncodedUtils;->encPath(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private encodeQuery(Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 170
    .local p1, "params":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    sget-object v0, Lcom/box/restclientv2/httpclientsupport/HttpClientConsts;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURLEncodedUtils;->format(Ljava/lang/Iterable;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private encodeUserInfo(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "userInfo"    # Ljava/lang/String;

    .prologue
    .line 162
    sget-object v0, Lcom/box/restclientv2/httpclientsupport/HttpClientConsts;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURLEncodedUtils;->encUserInfo(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static normalizePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 340
    if-nez p0, :cond_1

    .line 341
    const/4 p0, 0x0

    .line 352
    .local v0, "n":I
    :cond_0
    :goto_0
    return-object p0

    .line 343
    .end local v0    # "n":I
    :cond_1
    const/4 v0, 0x0

    .line 344
    .restart local v0    # "n":I
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_3

    .line 349
    :cond_2
    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 350
    add-int/lit8 v1, v0, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 345
    :cond_3
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_2

    .line 344
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private parseQuery(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/util/List;
    .locals 1
    .param p1, "query"    # Ljava/lang/String;
    .param p2, "charset"    # Ljava/nio/charset/Charset;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/nio/charset/Charset;",
            ")",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 80
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 81
    invoke-virtual {p2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURLEncodedUtils;->parse(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 83
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public addParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 3
    .param p1, "param"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 261
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    if-nez v0, :cond_0

    .line 262
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    .line 264
    :cond_0
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    new-instance v1, Lorg/apache/http/message/BasicNameValuePair;

    invoke-direct {v1, p1, p2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    iput-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    .line 266
    iput-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 267
    return-object p0
.end method

.method public build()Ljava/net/URI;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 90
    new-instance v0, Ljava/net/URI;

    invoke-direct {p0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->buildString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getFragment()Ljava/lang/String;
    .locals 1

    .prologue
    .line 331
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->fragment:Ljava/lang/String;

    return-object v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .prologue
    .line 310
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 318
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .prologue
    .line 314
    iget v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->port:I

    return v0
.end method

.method public getQueryParams()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;"
        }
    .end annotation

    .prologue
    .line 322
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 323
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 326
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0
.end method

.method public getScheme()Ljava/lang/String;
    .locals 1

    .prologue
    .line 302
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->scheme:Ljava/lang/String;

    return-object v0
.end method

.method public getUserInfo()Ljava/lang/String;
    .locals 1

    .prologue
    .line 306
    iget-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->userInfo:Ljava/lang/String;

    return-object v0
.end method

.method public removeQuery()Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    .line 238
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    .line 239
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 240
    return-object p0
.end method

.method public setFragment(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 1
    .param p1, "fragment"    # Ljava/lang/String;

    .prologue
    .line 296
    iput-object p1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->fragment:Ljava/lang/String;

    .line 297
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedFragment:Ljava/lang/String;

    .line 298
    return-object p0
.end method

.method public setHost(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 1
    .param p1, "host"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 207
    iput-object p1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->host:Ljava/lang/String;

    .line 208
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 209
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedAuthority:Ljava/lang/String;

    .line 210
    return-object p0
.end method

.method public setParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 5
    .param p1, "param"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 275
    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    if-nez v2, :cond_0

    .line 276
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    .line 278
    :cond_0
    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 279
    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/apache/http/NameValuePair;>;"
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    .line 286
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/apache/http/NameValuePair;>;"
    :cond_2
    iget-object v2, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    new-instance v3, Lorg/apache/http/message/BasicNameValuePair;

    invoke-direct {v3, p1, p2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    iput-object v4, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    .line 288
    iput-object v4, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 289
    return-object p0

    .line 280
    .restart local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/apache/http/NameValuePair;>;"
    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/http/NameValuePair;

    .line 281
    .local v1, "nvp":Lorg/apache/http/NameValuePair;
    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 282
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0
.end method

.method public setPath(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 227
    iput-object p1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->path:Ljava/lang/String;

    .line 228
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 229
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedPath:Ljava/lang/String;

    .line 230
    return-object p0
.end method

.method public setPort(I)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 1
    .param p1, "port"    # I

    .prologue
    const/4 v0, 0x0

    .line 217
    if-gez p1, :cond_0

    const/4 p1, -0x1

    .end local p1    # "port":I
    :cond_0
    iput p1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->port:I

    .line 218
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 219
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedAuthority:Ljava/lang/String;

    .line 220
    return-object p0
.end method

.method public setQuery(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 2
    .param p1, "query"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 251
    sget-object v0, Lcom/box/restclientv2/httpclientsupport/HttpClientConsts;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->parseQuery(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->queryParams:Ljava/util/List;

    .line 252
    iput-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedQuery:Ljava/lang/String;

    .line 253
    iput-object v1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 254
    return-object p0
.end method

.method public setScheme(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 0
    .param p1, "scheme"    # Ljava/lang/String;

    .prologue
    .line 181
    iput-object p1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->scheme:Ljava/lang/String;

    .line 182
    return-object p0
.end method

.method public setUserInfo(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 1
    .param p1, "userInfo"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 189
    iput-object p1, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->userInfo:Ljava/lang/String;

    .line 190
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedSchemeSpecificPart:Ljava/lang/String;

    .line 191
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedAuthority:Ljava/lang/String;

    .line 192
    iput-object v0, p0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->encodedUserInfo:Ljava/lang/String;

    .line 193
    return-object p0
.end method

.method public setUserInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    .locals 2
    .param p1, "username"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->setUserInfo(Ljava/lang/String;)Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 336
    invoke-direct {p0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->buildString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
