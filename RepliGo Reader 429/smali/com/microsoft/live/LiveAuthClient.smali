.class public Lcom/microsoft/live/LiveAuthClient;
.super Ljava/lang/Object;
.source "LiveAuthClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;,
        Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;,
        Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;,
        Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;,
        Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;,
        Lcom/microsoft/live/LiveAuthClient$SessionRefresher;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final NULL_LISTENER:Lcom/microsoft/live/LiveAuthListener;


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private final clientId:Ljava/lang/String;

.field private hasPendingLoginRequest:Z

.field private httpClient:Lorg/apache/http/client/HttpClient;

.field private scopesFromInitialize:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final session:Lcom/microsoft/live/LiveConnectSession;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 34
    const-class v0, Lcom/microsoft/live/LiveAuthClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveAuthClient;->$assertionsDisabled:Z

    .line 205
    new-instance v0, Lcom/microsoft/live/LiveAuthClient$1;

    invoke-direct {v0}, Lcom/microsoft/live/LiveAuthClient$1;-><init>()V

    sput-object v0, Lcom/microsoft/live/LiveAuthClient;->NULL_LISTENER:Lcom/microsoft/live/LiveAuthListener;

    .line 210
    return-void

    .line 34
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "clientId"    # Ljava/lang/String;

    .prologue
    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/microsoft/live/LiveAuthClient;->hasPendingLoginRequest:Z

    .line 232
    new-instance v0, Lcom/microsoft/live/LiveConnectSession;

    invoke-direct {v0, p0}, Lcom/microsoft/live/LiveConnectSession;-><init>(Lcom/microsoft/live/LiveAuthClient;)V

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    .line 242
    const-string v0, "context"

    invoke-static {p1, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 243
    const-string v0, "clientId"

    invoke-static {p2, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->applicationContext:Landroid/content/Context;

    .line 246
    iput-object p2, p0, Lcom/microsoft/live/LiveAuthClient;->clientId:Ljava/lang/String;

    .line 247
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/LiveAuthClient;)Lcom/microsoft/live/LiveConnectSession;
    .locals 1

    .prologue
    .line 227
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    return-object v0
.end method

.method static synthetic access$1(Lcom/microsoft/live/LiveAuthClient;)Z
    .locals 1

    .prologue
    .line 629
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->clearRefreshTokenFromPreferences()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2(Lcom/microsoft/live/LiveAuthClient;)Landroid/content/Context;
    .locals 1

    .prologue
    .line 212
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->applicationContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$3(Lcom/microsoft/live/LiveAuthClient;Z)V
    .locals 0

    .prologue
    .line 214
    iput-boolean p1, p0, Lcom/microsoft/live/LiveAuthClient;->hasPendingLoginRequest:Z

    return-void
.end method

.method private clearRefreshTokenFromPreferences()Z
    .locals 3

    .prologue
    .line 630
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 631
    .local v1, "settings":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 632
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "refresh_token"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 634
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    return v2
.end method

.method private getCookieKeysFromPreferences()Ljava/util/List;
    .locals 4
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
    .line 643
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 644
    .local v1, "settings":Landroid/content/SharedPreferences;
    const-string v2, "cookies"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 646
    .local v0, "cookieKeys":Ljava/lang/String;
    const-string v2, ","

    invoke-static {v0, v2}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private getRefreshTokenFromPreferences()Ljava/lang/String;
    .locals 3

    .prologue
    .line 656
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 657
    .local v0, "settings":Landroid/content/SharedPreferences;
    const-string v1, "refresh_token"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getSharedPreferences()Landroid/content/SharedPreferences;
    .locals 3

    .prologue
    .line 638
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->applicationContext:Landroid/content/Context;

    const-string v1, "com.microsoft.live"

    .line 639
    const/4 v2, 0x0

    .line 638
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getClientId()Ljava/lang/String;
    .locals 1

    .prologue
    .line 251
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->clientId:Ljava/lang/String;

    return-object v0
.end method

.method getHttpClient()Lorg/apache/http/client/HttpClient;
    .locals 1

    .prologue
    .line 575
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    return-object v0
.end method

.method getSession()Lcom/microsoft/live/LiveConnectSession;
    .locals 1

    .prologue
    .line 580
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    return-object v0
.end method

.method public initialize(Ljava/lang/Iterable;)Lcom/microsoft/live/LiveConnectSession;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/microsoft/live/LiveConnectSession;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveAuthException;
        }
    .end annotation

    .prologue
    .line 268
    .local p1, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 269
    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 273
    :cond_0
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iput-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    .line 274
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 277
    iget-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    invoke-static {v5}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    iput-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    .line 279
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->getRefreshTokenFromPreferences()Ljava/lang/String;

    move-result-object v1

    .line 281
    .local v1, "refreshToken":Ljava/lang/String;
    if-nez v1, :cond_2

    .line 282
    new-instance v5, Lcom/microsoft/live/LiveAuthException;

    const-string v6, "An error occured on the client during the operation."

    invoke-direct {v5, v6}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 274
    .end local v1    # "refreshToken":Ljava/lang/String;
    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 275
    .local v4, "scope":Ljava/lang/String;
    iget-object v6, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    invoke-interface {v6, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 286
    .end local v4    # "scope":Ljava/lang/String;
    .restart local v1    # "refreshToken":Ljava/lang/String;
    :cond_2
    new-instance v2, Lcom/microsoft/live/RefreshAccessTokenRequest;

    iget-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 287
    iget-object v6, p0, Lcom/microsoft/live/LiveAuthClient;->clientId:Ljava/lang/String;

    .line 289
    const-string v7, " "

    invoke-static {v7, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v7

    .line 286
    invoke-direct {v2, v5, v6, v1, v7}, Lcom/microsoft/live/RefreshAccessTokenRequest;-><init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    .local v2, "request":Lcom/microsoft/live/RefreshAccessTokenRequest;
    :try_start_0
    invoke-virtual {v2}, Lcom/microsoft/live/RefreshAccessTokenRequest;->execute()Lcom/microsoft/live/OAuthResponse;

    move-result-object v3

    .line 293
    .local v3, "response":Lcom/microsoft/live/OAuthResponse;
    new-instance v5, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;

    sget-object v6, Lcom/microsoft/live/LiveAuthClient;->NULL_LISTENER:Lcom/microsoft/live/LiveAuthListener;

    const/4 v7, 0x0

    invoke-direct {v5, p0, v6, v7}, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    invoke-interface {v3, v5}, Lcom/microsoft/live/OAuthResponse;->accept(Lcom/microsoft/live/OAuthResponseVisitor;)V

    .line 294
    new-instance v5, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;)V

    invoke-interface {v3, v5}, Lcom/microsoft/live/OAuthResponse;->accept(Lcom/microsoft/live/OAuthResponseVisitor;)V
    :try_end_0
    .catch Lcom/microsoft/live/LiveAuthException; {:try_start_0 .. :try_end_0} :catch_0

    .line 299
    iget-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    return-object v5

    .line 295
    .end local v3    # "response":Lcom/microsoft/live/OAuthResponse;
    :catch_0
    move-exception v0

    .line 296
    .local v0, "e":Lcom/microsoft/live/LiveAuthException;
    throw v0
.end method

.method public initialize(Lcom/microsoft/live/LiveAuthListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;

    .prologue
    .line 391
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/microsoft/live/LiveAuthClient;->initialize(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 392
    return-void
.end method

.method public initialize(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
    .locals 1
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p2, "userState"    # Ljava/lang/Object;

    .prologue
    .line 411
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/microsoft/live/LiveAuthClient;->initialize(Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 412
    return-void
.end method

.method public initialize(Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;)V
    .locals 1
    .param p2, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/microsoft/live/LiveAuthListener;",
            ")V"
        }
    .end annotation

    .prologue
    .line 319
    .local p1, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/microsoft/live/LiveAuthClient;->initialize(Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 320
    return-void
.end method

.method public initialize(Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
    .locals 9
    .param p2, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p3, "userState"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/microsoft/live/LiveAuthListener;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .prologue
    .local p1, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    const/4 v8, 0x0

    const/4 v7, 0x0

    .line 340
    if-nez p2, :cond_0

    .line 341
    sget-object p2, Lcom/microsoft/live/LiveAuthClient;->NULL_LISTENER:Lcom/microsoft/live/LiveAuthListener;

    .line 344
    :cond_0
    if-nez p1, :cond_1

    .line 345
    new-array v4, v7, [Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 349
    :cond_1
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iput-object v4, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    .line 350
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 353
    iget-object v4, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    iput-object v4, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    .line 355
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->getRefreshTokenFromPreferences()Ljava/lang/String;

    move-result-object v1

    .line 357
    .local v1, "refreshToken":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 358
    sget-object v4, Lcom/microsoft/live/LiveStatus;->UNKNOWN:Lcom/microsoft/live/LiveStatus;

    invoke-interface {p2, v4, v8, p3}, Lcom/microsoft/live/LiveAuthListener;->onAuthComplete(Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;Ljava/lang/Object;)V

    .line 373
    :goto_1
    return-void

    .line 350
    .end local v1    # "refreshToken":Ljava/lang/String;
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 351
    .local v3, "scope":Ljava/lang/String;
    iget-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 363
    .end local v3    # "scope":Ljava/lang/String;
    .restart local v1    # "refreshToken":Ljava/lang/String;
    :cond_3
    new-instance v2, Lcom/microsoft/live/RefreshAccessTokenRequest;

    iget-object v4, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 364
    iget-object v5, p0, Lcom/microsoft/live/LiveAuthClient;->clientId:Ljava/lang/String;

    .line 366
    const-string v6, " "

    invoke-static {v6, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v6

    .line 363
    invoke-direct {v2, v4, v5, v1, v6}, Lcom/microsoft/live/RefreshAccessTokenRequest;-><init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    .local v2, "request":Lcom/microsoft/live/RefreshAccessTokenRequest;
    new-instance v0, Lcom/microsoft/live/TokenRequestAsync;

    invoke-direct {v0, v2}, Lcom/microsoft/live/TokenRequestAsync;-><init>(Lcom/microsoft/live/TokenRequest;)V

    .line 369
    .local v0, "asyncRequest":Lcom/microsoft/live/TokenRequestAsync;
    new-instance v4, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;

    invoke-direct {v4, p0, p2, p3}, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Lcom/microsoft/live/TokenRequestAsync;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 370
    new-instance v4, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;

    invoke-direct {v4, p0, v8}, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;)V

    invoke-virtual {v0, v4}, Lcom/microsoft/live/TokenRequestAsync;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 372
    new-array v4, v7, [Ljava/lang/Void;

    invoke-virtual {v0, v4}, Lcom/microsoft/live/TokenRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_1
.end method

.method public login(Landroid/app/Activity;Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p3, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/microsoft/live/LiveAuthListener;",
            ")V"
        }
    .end annotation

    .prologue
    .line 432
    .local p2, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveAuthClient;->login(Landroid/app/Activity;Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 433
    return-void
.end method

.method public login(Landroid/app/Activity;Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
    .locals 8
    .param p1, "activity"    # Landroid/app/Activity;
    .param p3, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p4, "userState"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/microsoft/live/LiveAuthListener;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .prologue
    .local p2, "scopes":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 457
    const-string v1, "activity"

    invoke-static {p1, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 459
    if-nez p3, :cond_0

    .line 460
    sget-object p3, Lcom/microsoft/live/LiveAuthClient;->NULL_LISTENER:Lcom/microsoft/live/LiveAuthListener;

    .line 463
    :cond_0
    iget-boolean v1, p0, Lcom/microsoft/live/LiveAuthClient;->hasPendingLoginRequest:Z

    if-eqz v1, :cond_1

    .line 464
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Another login operation is already in progress."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 469
    :cond_1
    if-nez p2, :cond_2

    .line 470
    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    if-nez v1, :cond_3

    .line 471
    new-array v1, v6, [Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 478
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v1}, Lcom/microsoft/live/LiveConnectSession;->isExpired()Z

    move-result v1

    if-nez v1, :cond_4

    .line 479
    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v1, p2}, Lcom/microsoft/live/LiveConnectSession;->contains(Ljava/lang/Iterable;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 480
    .local v6, "showDialog":Z
    :goto_1
    if-nez v6, :cond_5

    .line 481
    sget-object v1, Lcom/microsoft/live/LiveStatus;->CONNECTED:Lcom/microsoft/live/LiveStatus;

    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-interface {p3, v1, v2, p4}, Lcom/microsoft/live/LiveAuthListener;->onAuthComplete(Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;Ljava/lang/Object;)V

    .line 510
    :goto_2
    return-void

    .line 473
    .end local v6    # "showDialog":Z
    :cond_3
    iget-object p2, p0, Lcom/microsoft/live/LiveAuthClient;->scopesFromInitialize:Ljava/util/Set;

    goto :goto_0

    :cond_4
    move v6, v7

    .line 478
    goto :goto_1

    .line 485
    .restart local v6    # "showDialog":Z
    :cond_5
    const-string v1, " "

    invoke-static {v1, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v5

    .line 486
    .local v5, "scope":Ljava/lang/String;
    sget-object v1, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v1}, Lcom/microsoft/live/Config;->getOAuthDesktopUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 487
    .local v4, "redirectUri":Ljava/lang/String;
    new-instance v0, Lcom/microsoft/live/AuthorizationRequest;

    .line 488
    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 489
    iget-object v3, p0, Lcom/microsoft/live/LiveAuthClient;->clientId:Ljava/lang/String;

    move-object v1, p1

    .line 487
    invoke-direct/range {v0 .. v5}, Lcom/microsoft/live/AuthorizationRequest;-><init>(Landroid/app/Activity;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    .local v0, "request":Lcom/microsoft/live/AuthorizationRequest;
    new-instance v1, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;

    invoke-direct {v1, p0, p3, p4}, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/microsoft/live/AuthorizationRequest;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 494
    new-instance v1, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;)V

    invoke-virtual {v0, v1}, Lcom/microsoft/live/AuthorizationRequest;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 495
    new-instance v1, Lcom/microsoft/live/LiveAuthClient$2;

    invoke-direct {v1, p0}, Lcom/microsoft/live/LiveAuthClient$2;-><init>(Lcom/microsoft/live/LiveAuthClient;)V

    invoke-virtual {v0, v1}, Lcom/microsoft/live/AuthorizationRequest;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 507
    iput-boolean v7, p0, Lcom/microsoft/live/LiveAuthClient;->hasPendingLoginRequest:Z

    .line 509
    invoke-virtual {v0}, Lcom/microsoft/live/AuthorizationRequest;->execute()V

    goto :goto_2
.end method

.method public logout(Lcom/microsoft/live/LiveAuthListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;

    .prologue
    .line 523
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/microsoft/live/LiveAuthClient;->logout(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 524
    return-void
.end method

.method public logout(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
    .locals 13
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p2, "userState"    # Ljava/lang/Object;

    .prologue
    .line 538
    if-nez p1, :cond_0

    .line 539
    sget-object p1, Lcom/microsoft/live/LiveAuthClient;->NULL_LISTENER:Lcom/microsoft/live/LiveAuthListener;

    .line 542
    :cond_0
    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/microsoft/live/LiveConnectSession;->setAccessToken(Ljava/lang/String;)V

    .line 543
    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/microsoft/live/LiveConnectSession;->setAuthenticationToken(Ljava/lang/String;)V

    .line 544
    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/microsoft/live/LiveConnectSession;->setRefreshToken(Ljava/lang/String;)V

    .line 545
    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/microsoft/live/LiveConnectSession;->setScopes(Ljava/lang/Iterable;)V

    .line 546
    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Lcom/microsoft/live/LiveConnectSession;->setTokenType(Ljava/lang/String;)V

    .line 548
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->clearRefreshTokenFromPreferences()Z

    .line 551
    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->applicationContext:Landroid/content/Context;

    invoke-static {v8}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    move-result-object v2

    .line 552
    .local v2, "cookieSyncManager":Landroid/webkit/CookieSyncManager;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v5

    .line 553
    .local v5, "manager":Landroid/webkit/CookieManager;
    sget-object v8, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v8}, Lcom/microsoft/live/Config;->getOAuthLogoutUri()Landroid/net/Uri;

    move-result-object v4

    .line 554
    .local v4, "logoutUri":Landroid/net/Uri;
    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    .line 555
    .local v6, "url":Ljava/lang/String;
    invoke-virtual {v4}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 557
    .local v3, "domain":Ljava/lang/String;
    invoke-direct {p0}, Lcom/microsoft/live/LiveAuthClient;->getCookieKeysFromPreferences()Ljava/util/List;

    move-result-object v1

    .line 558
    .local v1, "cookieKeys":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_1

    .line 569
    invoke-virtual {v2}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 570
    sget-object v8, Lcom/microsoft/live/LiveStatus;->UNKNOWN:Lcom/microsoft/live/LiveStatus;

    const/4 v9, 0x0

    invoke-interface {p1, v8, v9, p2}, Lcom/microsoft/live/LiveAuthListener;->onAuthComplete(Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;Ljava/lang/Object;)V

    .line 571
    return-void

    .line 558
    :cond_1
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 559
    .local v0, "cookieKey":Ljava/lang/String;
    const-string v9, ""

    const/4 v10, 0x4

    new-array v10, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    .line 560
    aput-object v0, v10, v11

    const/4 v11, 0x1

    .line 561
    const-string v12, "=; expires=Thu, 30-Oct-1980 16:00:00 GMT;domain="

    aput-object v12, v10, v11

    const/4 v11, 0x2

    .line 562
    aput-object v3, v10, v11

    const/4 v11, 0x3

    .line 563
    const-string v12, ";path=/;version=1"

    aput-object v12, v10, v11

    .line 559
    invoke-static {v9, v10}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 566
    .local v7, "value":Ljava/lang/String;
    invoke-virtual {v5, v6, v7}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method refresh()Z
    .locals 9

    .prologue
    const/4 v6, 0x0

    .line 589
    const-string v7, " "

    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v8}, Lcom/microsoft/live/LiveConnectSession;->getScopes()Ljava/lang/Iterable;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v5

    .line 590
    .local v5, "scope":Ljava/lang/String;
    iget-object v7, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-virtual {v7}, Lcom/microsoft/live/LiveConnectSession;->getRefreshToken()Ljava/lang/String;

    move-result-object v1

    .line 592
    .local v1, "refreshToken":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 610
    :goto_0
    return v6

    .line 597
    :cond_0
    new-instance v3, Lcom/microsoft/live/RefreshAccessTokenRequest;

    iget-object v7, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    iget-object v8, p0, Lcom/microsoft/live/LiveAuthClient;->clientId:Ljava/lang/String;

    invoke-direct {v3, v7, v8, v1, v5}, Lcom/microsoft/live/RefreshAccessTokenRequest;-><init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    .local v3, "request":Lcom/microsoft/live/RefreshAccessTokenRequest;
    :try_start_0
    invoke-virtual {v3}, Lcom/microsoft/live/RefreshAccessTokenRequest;->execute()Lcom/microsoft/live/OAuthResponse;
    :try_end_0
    .catch Lcom/microsoft/live/LiveAuthException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 606
    .local v4, "response":Lcom/microsoft/live/OAuthResponse;
    new-instance v2, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;

    iget-object v6, p0, Lcom/microsoft/live/LiveAuthClient;->session:Lcom/microsoft/live/LiveConnectSession;

    invoke-direct {v2, v6}, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;-><init>(Lcom/microsoft/live/LiveConnectSession;)V

    .line 607
    .local v2, "refresher":Lcom/microsoft/live/LiveAuthClient$SessionRefresher;
    invoke-interface {v4, v2}, Lcom/microsoft/live/OAuthResponse;->accept(Lcom/microsoft/live/OAuthResponseVisitor;)V

    .line 608
    new-instance v6, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;

    const/4 v7, 0x0

    invoke-direct {v6, p0, v7}, Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;-><init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthClient$RefreshTokenWriter;)V

    invoke-interface {v4, v6}, Lcom/microsoft/live/OAuthResponse;->accept(Lcom/microsoft/live/OAuthResponseVisitor;)V

    .line 610
    invoke-virtual {v2}, Lcom/microsoft/live/LiveAuthClient$SessionRefresher;->visitedSuccessfulResponse()Z

    move-result v6

    goto :goto_0

    .line 602
    .end local v2    # "refresher":Lcom/microsoft/live/LiveAuthClient$SessionRefresher;
    .end local v4    # "response":Lcom/microsoft/live/OAuthResponse;
    :catch_0
    move-exception v0

    .line 603
    .local v0, "e":Lcom/microsoft/live/LiveAuthException;
    goto :goto_0
.end method

.method setHttpClient(Lorg/apache/http/client/HttpClient;)V
    .locals 1
    .param p1, "client"    # Lorg/apache/http/client/HttpClient;

    .prologue
    .line 619
    sget-boolean v0, Lcom/microsoft/live/LiveAuthClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 620
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 621
    return-void
.end method
