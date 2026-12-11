.class Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;
.super Landroid/webkit/WebViewClient;
.source "AuthorizationRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AuthorizationWebViewClient"
.end annotation


# instance fields
.field private final cookieKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final cookieManager:Landroid/webkit/CookieManager;

.field final synthetic this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;


# direct methods
.method public constructor <init>(Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;)V
    .locals 1

    .prologue
    .line 65
    iput-object p1, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 67
    invoke-virtual {p1}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 68
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieManager:Landroid/webkit/CookieManager;

    .line 69
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieKeys:Ljava/util/Set;

    .line 70
    return-void
.end method

.method private saveCookiesInMemory(Ljava/lang/String;)V
    .locals 8
    .param p1, "cookie"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 131
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 141
    :cond_0
    return-void

    .line 135
    :cond_1
    const-string v4, "; "

    invoke-static {p1, v4}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 136
    .local v3, "pairs":[Ljava/lang/String;
    array-length v6, v3

    move v4, v5

    :goto_0
    if-ge v4, v6, :cond_0

    aget-object v2, v3, v4

    .line 137
    .local v2, "pair":Ljava/lang/String;
    const-string v7, "="

    invoke-virtual {v2, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 138
    .local v0, "index":I
    invoke-virtual {v2, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 139
    .local v1, "key":Ljava/lang/String;
    iget-object v7, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieKeys:Ljava/util/Set;

    invoke-interface {v7, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 136
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method private saveCookiesToPreferences()V
    .locals 7

    .prologue
    .line 145
    iget-object v4, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-virtual {v4}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "com.microsoft.live"

    .line 146
    const/4 v6, 0x0

    .line 145
    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 152
    .local v1, "preferences":Landroid/content/SharedPreferences;
    const-string v4, "cookies"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 153
    .local v2, "value":Ljava/lang/String;
    const-string v4, ","

    invoke-static {v2, v4}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 155
    .local v3, "valueSplit":[Ljava/lang/String;
    iget-object v4, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieKeys:Ljava/util/Set;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 157
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 158
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v4, ","

    iget-object v5, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieKeys:Ljava/util/Set;

    invoke-static {v4, v5}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    .line 159
    const-string v4, "cookies"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 160
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 165
    iget-object v4, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieKeys:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->clear()V

    .line 166
    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 5
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 84
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 87
    .local v2, "uri":Landroid/net/Uri;
    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v4}, Lcom/microsoft/live/Config;->getOAuthLogoutUri()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 88
    iget-object v3, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->cookieManager:Landroid/webkit/CookieManager;

    invoke-virtual {v3, p2}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->saveCookiesInMemory(Ljava/lang/String;)V

    .line 91
    :cond_0
    sget-object v3, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v3}, Lcom/microsoft/live/Config;->getOAuthDesktopUri()Landroid/net/Uri;

    move-result-object v0

    .line 92
    .local v0, "endUri":Landroid/net/Uri;
    sget-object v3, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->INSTANCE:Lcom/microsoft/live/AuthorizationRequest$UriComparator;

    invoke-virtual {v3, v2, v0}, Lcom/microsoft/live/AuthorizationRequest$UriComparator;->compare(Landroid/net/Uri;Landroid/net/Uri;)I

    move-result v3

    if-nez v3, :cond_1

    const/4 v1, 0x1

    .line 93
    .local v1, "isEndUri":Z
    :goto_0
    if-nez v1, :cond_2

    .line 101
    :goto_1
    return-void

    .line 92
    .end local v1    # "isEndUri":Z
    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    .line 97
    .restart local v1    # "isEndUri":Z
    :cond_2
    invoke-direct {p0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->saveCookiesToPreferences()V

    .line 99
    iget-object v3, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-static {v3}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->access$0(Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;)Lcom/microsoft/live/AuthorizationRequest;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/microsoft/live/AuthorizationRequest;->access$0(Lcom/microsoft/live/AuthorizationRequest;Landroid/net/Uri;)V

    .line 100
    iget-object v3, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-virtual {v3}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->dismiss()V

    goto :goto_1
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "errorCode"    # I
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "failingUrl"    # Ljava/lang/String;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-static {v0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->access$0(Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;)Lcom/microsoft/live/AuthorizationRequest;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1, p3, p4}, Lcom/microsoft/live/AuthorizationRequest;->access$1(Lcom/microsoft/live/AuthorizationRequest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;->this$1:Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-virtual {v0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->dismiss()V

    .line 120
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p3, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 126
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 127
    return-void
.end method
