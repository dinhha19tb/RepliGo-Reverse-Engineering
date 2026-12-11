.class Lcom/microsoft/live/UriBuilder;
.super Ljava/lang/Object;
.source "UriBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/UriBuilder$QueryParameter;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final AMPERSAND:Ljava/lang/String; = "&"

.field private static final EQUAL:Ljava/lang/String; = "="

.field private static final FORWARD_SLASH:C = '/'


# instance fields
.field private host:Ljava/lang/String;

.field private path:Ljava/lang/StringBuilder;

.field private final queryParameters:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList",
            "<",
            "Lcom/microsoft/live/UriBuilder$QueryParameter;",
            ">;"
        }
    .end annotation
.end field

.field private scheme:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-class v0, Lcom/microsoft/live/UriBuilder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    .line 71
    return-void

    .line 21
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    .line 93
    return-void
.end method

.method public static newInstance(Landroid/net/Uri;)Lcom/microsoft/live/UriBuilder;
    .locals 2
    .param p0, "uri"    # Landroid/net/Uri;

    .prologue
    .line 85
    new-instance v0, Lcom/microsoft/live/UriBuilder;

    invoke-direct {v0}, Lcom/microsoft/live/UriBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/microsoft/live/UriBuilder;->scheme(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    .line 86
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/microsoft/live/UriBuilder;->host(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    .line 87
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/microsoft/live/UriBuilder;->path(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    .line 88
    invoke-virtual {p0}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/microsoft/live/UriBuilder;->query(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    .line 85
    return-object v0
.end method


# virtual methods
.method public appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 106
    sget-boolean v0, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 107
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 109
    :cond_1
    iget-object v0, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    new-instance v1, Lcom/microsoft/live/UriBuilder$QueryParameter;

    invoke-direct {v1, p1, p2}, Lcom/microsoft/live/UriBuilder$QueryParameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 111
    return-object p0
.end method

.method public appendQueryString(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 12
    .param p1, "queryString"    # Ljava/lang/String;

    .prologue
    const/4 v11, 0x1

    const/4 v6, 0x0

    .line 124
    if-nez p1, :cond_1

    .line 145
    :cond_0
    return-object p0

    .line 128
    :cond_1
    const-string v5, "&"

    invoke-static {p1, v5}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 129
    .local v2, "pairs":[Ljava/lang/String;
    array-length v7, v2

    move v5, v6

    :goto_0
    if-ge v5, v7, :cond_0

    aget-object v1, v2, v5

    .line 130
    .local v1, "pair":Ljava/lang/String;
    const-string v8, "="

    invoke-static {v1, v8}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 131
    .local v3, "splitPair":[Ljava/lang/String;
    array-length v8, v3

    const/4 v9, 0x2

    if-ne v8, v9, :cond_2

    .line 132
    aget-object v0, v3, v6

    .line 133
    .local v0, "key":Ljava/lang/String;
    aget-object v4, v3, v11

    .line 135
    .local v4, "value":Ljava/lang/String;
    iget-object v8, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    new-instance v9, Lcom/microsoft/live/UriBuilder$QueryParameter;

    invoke-direct {v9, v0, v4}, Lcom/microsoft/live/UriBuilder$QueryParameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 129
    .end local v0    # "key":Ljava/lang/String;
    .end local v4    # "value":Ljava/lang/String;
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 136
    :cond_2
    array-length v8, v3

    if-ne v8, v11, :cond_3

    .line 137
    aget-object v0, v3, v6

    .line 139
    .restart local v0    # "key":Ljava/lang/String;
    iget-object v8, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    new-instance v9, Lcom/microsoft/live/UriBuilder$QueryParameter;

    invoke-direct {v9, v0}, Lcom/microsoft/live/UriBuilder$QueryParameter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 141
    .end local v0    # "key":Ljava/lang/String;
    :cond_3
    const-string v8, "com.microsoft.live.UriBuilder"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Invalid query parameter: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method public appendToPath(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 8
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    const/16 v7, 0x2f

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 155
    sget-boolean v5, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    if-nez v5, :cond_0

    if-nez p1, :cond_0

    new-instance v3, Ljava/lang/AssertionError;

    invoke-direct {v3}, Ljava/lang/AssertionError;-><init>()V

    throw v3

    .line 157
    :cond_0
    iget-object v5, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    if-nez v5, :cond_2

    .line 158
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    .line 180
    :cond_1
    :goto_0
    return-object p0

    .line 160
    :cond_2
    iget-object v5, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v1, v3

    .line 162
    .local v1, "endsWithSlash":Z
    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 164
    .local v2, "pathIsEmpty":Z
    if-eqz v2, :cond_5

    move v0, v3

    .line 166
    .local v0, "beginsWithSlash":Z
    :goto_2
    if-eqz v1, :cond_7

    if-eqz v0, :cond_7

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v4, :cond_1

    .line 168
    iget-object v3, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 161
    .end local v0    # "beginsWithSlash":Z
    .end local v1    # "endsWithSlash":Z
    .end local v2    # "pathIsEmpty":Z
    :cond_3
    iget-object v5, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v7, :cond_4

    move v1, v4

    goto :goto_1

    :cond_4
    move v1, v3

    goto :goto_1

    .line 164
    .restart local v1    # "endsWithSlash":Z
    .restart local v2    # "pathIsEmpty":Z
    :cond_5
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v7, :cond_6

    move v0, v4

    goto :goto_2

    :cond_6
    move v0, v3

    goto :goto_2

    .line 171
    .restart local v0    # "beginsWithSlash":Z
    :cond_7
    if-nez v1, :cond_8

    if-nez v0, :cond_8

    .line 172
    if-nez v2, :cond_1

    .line 173
    iget-object v3, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 176
    :cond_8
    iget-object v3, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public build()Landroid/net/Uri;
    .locals 3

    .prologue
    .line 189
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    iget-object v1, p0, Lcom/microsoft/live/UriBuilder;->scheme:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 190
    iget-object v1, p0, Lcom/microsoft/live/UriBuilder;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    .line 191
    iget-object v0, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    if-nez v0, :cond_0

    const-string v0, ""

    :goto_0
    invoke-virtual {v1, v0}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 192
    const-string v1, "&"

    iget-object v2, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->encodedQuery(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 189
    return-object v0

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public host(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 1
    .param p1, "host"    # Ljava/lang/String;

    .prologue
    .line 202
    sget-boolean v0, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 203
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/UriBuilder;->host:Ljava/lang/String;

    .line 205
    return-object p0
.end method

.method public path(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 215
    sget-boolean v0, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 216
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/microsoft/live/UriBuilder;->path:Ljava/lang/StringBuilder;

    .line 218
    return-object p0
.end method

.method public query(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 1
    .param p1, "queryString"    # Ljava/lang/String;

    .prologue
    .line 229
    iget-object v0, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 231
    invoke-virtual {p0, p1}, Lcom/microsoft/live/UriBuilder;->appendQueryString(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    move-result-object v0

    return-object v0
.end method

.method public removeQueryParametersWithKey(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 3
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 246
    iget-object v2, p0, Lcom/microsoft/live/UriBuilder;->queryParameters:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 248
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/microsoft/live/UriBuilder$QueryParameter;>;"
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 255
    return-object p0

    .line 249
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/microsoft/live/UriBuilder$QueryParameter;

    .line 250
    .local v1, "qp":Lcom/microsoft/live/UriBuilder$QueryParameter;
    invoke-virtual {v1}, Lcom/microsoft/live/UriBuilder$QueryParameter;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 251
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0
.end method

.method public scheme(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;
    .locals 1
    .param p1, "scheme"    # Ljava/lang/String;

    .prologue
    .line 264
    sget-boolean v0, Lcom/microsoft/live/UriBuilder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 265
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/UriBuilder;->scheme:Ljava/lang/String;

    .line 267
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 275
    invoke-virtual {p0}, Lcom/microsoft/live/UriBuilder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
