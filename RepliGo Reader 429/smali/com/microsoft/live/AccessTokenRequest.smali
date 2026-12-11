.class Lcom/microsoft/live/AccessTokenRequest;
.super Lcom/microsoft/live/TokenRequest;
.source "AccessTokenRequest.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final code:Ljava/lang/String;

.field private final grantType:Lcom/microsoft/live/OAuth$GrantType;

.field private final redirectUri:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 25
    const-class v0, Lcom/microsoft/live/AccessTokenRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/AccessTokenRequest;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "client"    # Lorg/apache/http/client/HttpClient;
    .param p2, "clientId"    # Ljava/lang/String;
    .param p3, "redirectUri"    # Ljava/lang/String;
    .param p4, "code"    # Ljava/lang/String;

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/TokenRequest;-><init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 57
    sget-boolean v0, Lcom/microsoft/live/AccessTokenRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 58
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/AccessTokenRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 60
    :cond_1
    iput-object p3, p0, Lcom/microsoft/live/AccessTokenRequest;->redirectUri:Ljava/lang/String;

    .line 61
    iput-object p4, p0, Lcom/microsoft/live/AccessTokenRequest;->code:Ljava/lang/String;

    .line 62
    sget-object v0, Lcom/microsoft/live/OAuth$GrantType;->AUTHORIZATION_CODE:Lcom/microsoft/live/OAuth$GrantType;

    iput-object v0, p0, Lcom/microsoft/live/AccessTokenRequest;->grantType:Lcom/microsoft/live/OAuth$GrantType;

    .line 63
    return-void
.end method


# virtual methods
.method protected constructBody(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 72
    .local p1, "body":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    const-string v1, "code"

    iget-object v2, p0, Lcom/microsoft/live/AccessTokenRequest;->code:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    const-string v1, "redirect_uri"

    iget-object v2, p0, Lcom/microsoft/live/AccessTokenRequest;->redirectUri:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    const-string v1, "grant_type"

    .line 75
    iget-object v2, p0, Lcom/microsoft/live/AccessTokenRequest;->grantType:Lcom/microsoft/live/OAuth$GrantType;

    invoke-virtual {v2}, Lcom/microsoft/live/OAuth$GrantType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    return-void
.end method
