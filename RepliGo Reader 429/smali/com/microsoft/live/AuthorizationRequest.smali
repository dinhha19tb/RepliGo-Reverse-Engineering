.class Lcom/microsoft/live/AuthorizationRequest;
.super Ljava/lang/Object;
.source "AuthorizationRequest.java"

# interfaces
.implements Lcom/microsoft/live/ObservableOAuthRequest;
.implements Lcom/microsoft/live/OAuthRequestObserver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;,
        Lcom/microsoft/live/AuthorizationRequest$UriComparator;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final AMPERSAND:Ljava/lang/String; = "&"

.field private static final EQUALS:Ljava/lang/String; = "="


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final client:Lorg/apache/http/client/HttpClient;

.field private final clientId:Ljava/lang/String;

.field private final observable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

.field private final redirectUri:Ljava/lang/String;

.field private final scope:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 46
    const-class v0, Lcom/microsoft/live/AuthorizationRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    .line 254
    return-void

    .line 46
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Landroid/app/Activity;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p3, "clientId"    # Ljava/lang/String;
    .param p4, "redirectUri"    # Ljava/lang/String;
    .param p5, "scope"    # Ljava/lang/String;

    .prologue
    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 289
    sget-boolean v0, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 290
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 291
    :cond_1
    sget-boolean v0, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 292
    :cond_2
    sget-boolean v0, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_3

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 293
    :cond_3
    sget-boolean v0, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_4

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 295
    :cond_4
    iput-object p1, p0, Lcom/microsoft/live/AuthorizationRequest;->activity:Landroid/app/Activity;

    .line 296
    iput-object p2, p0, Lcom/microsoft/live/AuthorizationRequest;->client:Lorg/apache/http/client/HttpClient;

    .line 297
    iput-object p3, p0, Lcom/microsoft/live/AuthorizationRequest;->clientId:Ljava/lang/String;

    .line 298
    iput-object p4, p0, Lcom/microsoft/live/AuthorizationRequest;->redirectUri:Ljava/lang/String;

    .line 299
    new-instance v0, Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-direct {v0}, Lcom/microsoft/live/DefaultObservableOAuthRequest;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/AuthorizationRequest;->observable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    .line 300
    iput-object p5, p0, Lcom/microsoft/live/AuthorizationRequest;->scope:Ljava/lang/String;

    .line 301
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/AuthorizationRequest;Landroid/net/Uri;)V
    .locals 0

    .prologue
    .line 418
    invoke-direct {p0, p1}, Lcom/microsoft/live/AuthorizationRequest;->onEndUri(Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$1(Lcom/microsoft/live/AuthorizationRequest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 489
    invoke-direct {p0, p1, p2, p3}, Lcom/microsoft/live/AuthorizationRequest;->onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2(Lcom/microsoft/live/AuthorizationRequest;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 277
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method private getDisplayParameter()Ljava/lang/String;
    .locals 3

    .prologue
    .line 351
    iget-object v2, p0, Lcom/microsoft/live/AuthorizationRequest;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/microsoft/live/ScreenSize;->determineScreenSize(Landroid/app/Activity;)Lcom/microsoft/live/ScreenSize;

    move-result-object v1

    .line 352
    .local v1, "screenSize":Lcom/microsoft/live/ScreenSize;
    invoke-virtual {v1}, Lcom/microsoft/live/ScreenSize;->getDeviceType()Lcom/microsoft/live/DeviceType;

    move-result-object v0

    .line 354
    .local v0, "deviceType":Lcom/microsoft/live/DeviceType;
    invoke-virtual {v0}, Lcom/microsoft/live/DeviceType;->getDisplayParameter()Lcom/microsoft/live/OAuth$DisplayType;

    move-result-object v2

    invoke-virtual {v2}, Lcom/microsoft/live/OAuth$DisplayType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static getFragmentParametersMap(Landroid/net/Uri;)Ljava/util/Map;
    .locals 11
    .param p0, "uri"    # Landroid/net/Uri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    .line 263
    invoke-virtual {p0}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v1

    .line 264
    .local v1, "fragment":Ljava/lang/String;
    const-string v7, "&"

    invoke-static {v1, v7}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 265
    .local v5, "keyValuePairs":[Ljava/lang/String;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 267
    .local v0, "fragementParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    array-length v9, v5

    move v7, v8

    :goto_0
    if-lt v7, v9, :cond_0

    .line 274
    return-object v0

    .line 267
    :cond_0
    aget-object v4, v5, v7

    .line 268
    .local v4, "keyValuePair":Ljava/lang/String;
    const-string v10, "="

    invoke-virtual {v4, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 269
    .local v2, "index":I
    invoke-virtual {v4, v8, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 270
    .local v3, "key":Ljava/lang/String;
    add-int/lit8 v10, v2, 0x1

    invoke-virtual {v4, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 271
    .local v6, "value":Ljava/lang/String;
    invoke-interface {v0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    add-int/lit8 v7, v7, 0x1

    goto :goto_0
.end method

.method private onAccessTokenResponse(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 369
    .local p1, "fragmentParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-boolean v2, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    if-nez p1, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 373
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/microsoft/live/OAuthSuccessfulResponse;->createFromFragment(Ljava/util/Map;)Lcom/microsoft/live/OAuthSuccessfulResponse;
    :try_end_0
    .catch Lcom/microsoft/live/LiveAuthException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 379
    .local v1, "response":Lcom/microsoft/live/OAuthSuccessfulResponse;
    invoke-virtual {p0, v1}, Lcom/microsoft/live/AuthorizationRequest;->onResponse(Lcom/microsoft/live/OAuthResponse;)V

    .line 380
    .end local v1    # "response":Lcom/microsoft/live/OAuthSuccessfulResponse;
    :goto_0
    return-void

    .line 374
    :catch_0
    move-exception v0

    .line 375
    .local v0, "e":Lcom/microsoft/live/LiveAuthException;
    invoke-virtual {p0, v0}, Lcom/microsoft/live/AuthorizationRequest;->onException(Lcom/microsoft/live/LiveAuthException;)V

    goto :goto_0
.end method

.method private onAuthorizationResponse(Ljava/lang/String;)V
    .locals 5
    .param p1, "code"    # Ljava/lang/String;

    .prologue
    .line 393
    sget-boolean v2, Lcom/microsoft/live/AuthorizationRequest;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 398
    :cond_0
    new-instance v0, Lcom/microsoft/live/AccessTokenRequest;

    iget-object v2, p0, Lcom/microsoft/live/AuthorizationRequest;->client:Lorg/apache/http/client/HttpClient;

    .line 399
    iget-object v3, p0, Lcom/microsoft/live/AuthorizationRequest;->clientId:Ljava/lang/String;

    .line 400
    iget-object v4, p0, Lcom/microsoft/live/AuthorizationRequest;->redirectUri:Ljava/lang/String;

    .line 398
    invoke-direct {v0, v2, v3, v4, p1}, Lcom/microsoft/live/AccessTokenRequest;-><init>(Lorg/apache/http/client/HttpClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    .local v0, "request":Lcom/microsoft/live/AccessTokenRequest;
    new-instance v1, Lcom/microsoft/live/TokenRequestAsync;

    invoke-direct {v1, v0}, Lcom/microsoft/live/TokenRequestAsync;-><init>(Lcom/microsoft/live/TokenRequest;)V

    .line 406
    .local v1, "requestAsync":Lcom/microsoft/live/TokenRequestAsync;
    invoke-virtual {v1, p0}, Lcom/microsoft/live/TokenRequestAsync;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 407
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v1, v2}, Lcom/microsoft/live/TokenRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 408
    return-void
.end method

.method private onEndUri(Landroid/net/Uri;)V
    .locals 12
    .param p1, "endUri"    # Landroid/net/Uri;

    .prologue
    const/4 v9, 0x1

    const/4 v10, 0x0

    .line 426
    invoke-virtual {p1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_0

    move v5, v9

    .line 427
    .local v5, "hasFragment":Z
    :goto_0
    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1

    move v6, v9

    .line 428
    .local v6, "hasQueryParameters":Z
    :goto_1
    if-nez v5, :cond_2

    if-nez v6, :cond_2

    move v7, v9

    .line 431
    .local v7, "invalidUri":Z
    :goto_2
    if-eqz v7, :cond_3

    .line 432
    invoke-direct {p0}, Lcom/microsoft/live/AuthorizationRequest;->onInvalidUri()V

    .line 477
    :goto_3
    return-void

    .end local v5    # "hasFragment":Z
    .end local v6    # "hasQueryParameters":Z
    .end local v7    # "invalidUri":Z
    :cond_0
    move v5, v10

    .line 426
    goto :goto_0

    .restart local v5    # "hasFragment":Z
    :cond_1
    move v6, v10

    .line 427
    goto :goto_1

    .restart local v6    # "hasQueryParameters":Z
    :cond_2
    move v7, v10

    .line 428
    goto :goto_2

    .line 436
    .restart local v7    # "invalidUri":Z
    :cond_3
    if-eqz v5, :cond_6

    .line 438
    invoke-static {p1}, Lcom/microsoft/live/AuthorizationRequest;->getFragmentParametersMap(Landroid/net/Uri;)Ljava/util/Map;

    move-result-object v4

    .line 441
    .local v4, "fragmentParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v11, "access_token"

    invoke-interface {v4, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 442
    const-string v11, "token_type"

    invoke-interface {v4, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    move v8, v9

    .line 443
    .local v8, "isSuccessfulResponse":Z
    :goto_4
    if-eqz v8, :cond_5

    .line 444
    invoke-direct {p0, v4}, Lcom/microsoft/live/AuthorizationRequest;->onAccessTokenResponse(Ljava/util/Map;)V

    goto :goto_3

    .end local v8    # "isSuccessfulResponse":Z
    :cond_4
    move v8, v10

    .line 440
    goto :goto_4

    .line 448
    .restart local v8    # "isSuccessfulResponse":Z
    :cond_5
    const-string v9, "error"

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 449
    .local v1, "error":Ljava/lang/String;
    if-eqz v1, :cond_6

    .line 450
    const-string v9, "error_description"

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 451
    .local v2, "errorDescription":Ljava/lang/String;
    const-string v9, "error_uri"

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 452
    .local v3, "errorUri":Ljava/lang/String;
    invoke-direct {p0, v1, v2, v3}, Lcom/microsoft/live/AuthorizationRequest;->onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 457
    .end local v1    # "error":Ljava/lang/String;
    .end local v2    # "errorDescription":Ljava/lang/String;
    .end local v3    # "errorUri":Ljava/lang/String;
    .end local v4    # "fragmentParameters":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v8    # "isSuccessfulResponse":Z
    :cond_6
    if-eqz v6, :cond_8

    .line 458
    const-string v9, "code"

    invoke-virtual {p1, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 459
    .local v0, "code":Ljava/lang/String;
    if-eqz v0, :cond_7

    .line 460
    invoke-direct {p0, v0}, Lcom/microsoft/live/AuthorizationRequest;->onAuthorizationResponse(Ljava/lang/String;)V

    goto :goto_3

    .line 464
    :cond_7
    const-string v9, "error"

    invoke-virtual {p1, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 465
    .restart local v1    # "error":Ljava/lang/String;
    if-eqz v1, :cond_8

    .line 466
    const-string v9, "error_description"

    invoke-virtual {p1, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 467
    .restart local v2    # "errorDescription":Ljava/lang/String;
    const-string v9, "error_uri"

    invoke-virtual {p1, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 468
    .restart local v3    # "errorUri":Ljava/lang/String;
    invoke-direct {p0, v1, v2, v3}, Lcom/microsoft/live/AuthorizationRequest;->onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 476
    .end local v0    # "code":Ljava/lang/String;
    .end local v1    # "error":Ljava/lang/String;
    .end local v2    # "errorDescription":Ljava/lang/String;
    .end local v3    # "errorUri":Ljava/lang/String;
    :cond_8
    invoke-direct {p0}, Lcom/microsoft/live/AuthorizationRequest;->onInvalidUri()V

    goto :goto_3
.end method

.method private onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Ljava/lang/String;
    .param p2, "errorDescription"    # Ljava/lang/String;
    .param p3, "errorUri"    # Ljava/lang/String;

    .prologue
    .line 490
    new-instance v0, Lcom/microsoft/live/LiveAuthException;

    invoke-direct {v0, p1, p2, p3}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    .local v0, "exception":Lcom/microsoft/live/LiveAuthException;
    invoke-virtual {p0, v0}, Lcom/microsoft/live/AuthorizationRequest;->onException(Lcom/microsoft/live/LiveAuthException;)V

    .line 494
    return-void
.end method

.method private onInvalidUri()V
    .locals 2

    .prologue
    .line 504
    new-instance v0, Lcom/microsoft/live/LiveAuthException;

    const-string v1, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v0, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;)V

    .line 505
    .local v0, "exception":Lcom/microsoft/live/LiveAuthException;
    invoke-virtual {p0, v0}, Lcom/microsoft/live/AuthorizationRequest;->onException(Lcom/microsoft/live/LiveAuthException;)V

    .line 506
    return-void
.end method


# virtual methods
.method public addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V
    .locals 1
    .param p1, "observer"    # Lcom/microsoft/live/OAuthRequestObserver;

    .prologue
    .line 305
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest;->observable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 306
    return-void
.end method

.method public execute()V
    .locals 8

    .prologue
    .line 314
    invoke-direct {p0}, Lcom/microsoft/live/AuthorizationRequest;->getDisplayParameter()Ljava/lang/String;

    move-result-object v0

    .line 315
    .local v0, "displayType":Ljava/lang/String;
    sget-object v5, Lcom/microsoft/live/OAuth$ResponseType;->CODE:Lcom/microsoft/live/OAuth$ResponseType;

    invoke-virtual {v5}, Lcom/microsoft/live/OAuth$ResponseType;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 316
    .local v4, "responseType":Ljava/lang/String;
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    .line 317
    .local v1, "locale":Ljava/lang/String;
    sget-object v5, Lcom/microsoft/live/Config;->INSTANCE:Lcom/microsoft/live/Config;

    invoke-virtual {v5}, Lcom/microsoft/live/Config;->getOAuthAuthorizeUri()Landroid/net/Uri;

    move-result-object v5

    .line 318
    invoke-virtual {v5}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    .line 319
    const-string v6, "client_id"

    iget-object v7, p0, Lcom/microsoft/live/AuthorizationRequest;->clientId:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    .line 320
    const-string v6, "scope"

    iget-object v7, p0, Lcom/microsoft/live/AuthorizationRequest;->scope:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    .line 321
    const-string v6, "display"

    invoke-virtual {v5, v6, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    .line 322
    const-string v6, "response_type"

    invoke-virtual {v5, v6, v4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    .line 323
    const-string v6, "locale"

    invoke-virtual {v5, v6, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    .line 324
    const-string v6, "redirect_uri"

    iget-object v7, p0, Lcom/microsoft/live/AuthorizationRequest;->redirectUri:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    .line 325
    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    .line 327
    .local v3, "requestUri":Landroid/net/Uri;
    new-instance v2, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;

    invoke-direct {v2, p0, v3}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;-><init>(Lcom/microsoft/live/AuthorizationRequest;Landroid/net/Uri;)V

    .line 328
    .local v2, "oAuthDialog":Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;
    invoke-virtual {v2}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->show()V

    .line 329
    return-void
.end method

.method public onException(Lcom/microsoft/live/LiveAuthException;)V
    .locals 1
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;

    .prologue
    .line 333
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest;->observable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->notifyObservers(Lcom/microsoft/live/LiveAuthException;)V

    .line 334
    return-void
.end method

.method public onResponse(Lcom/microsoft/live/OAuthResponse;)V
    .locals 1
    .param p1, "response"    # Lcom/microsoft/live/OAuthResponse;

    .prologue
    .line 338
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest;->observable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->notifyObservers(Lcom/microsoft/live/OAuthResponse;)V

    .line 339
    return-void
.end method

.method public removeObserver(Lcom/microsoft/live/OAuthRequestObserver;)Z
    .locals 1
    .param p1, "observer"    # Lcom/microsoft/live/OAuthRequestObserver;

    .prologue
    .line 343
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest;->observable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->removeObserver(Lcom/microsoft/live/OAuthRequestObserver;)Z

    move-result v0

    return v0
.end method
