.class Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;
.super Landroid/webkit/WebViewClient;
.source "OAuthWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/box/boxandroidlibv2/views/OAuthWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OAuthWebViewClient"
.end annotation


# instance fields
.field private allowShowRedirectPage:Z

.field private deviceId:Ljava/lang/String;

.field private deviceName:Ljava/lang/String;

.field private mActivity:Landroid/app/Activity;

.field private mBoxClient:Lcom/box/boxjavalibv2/BoxClient;

.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mwebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

.field private startedCreateOAuth:Z


# direct methods
.method public constructor <init>(Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;Landroid/app/Activity;Lcom/box/boxjavalibv2/BoxClient;)V
    .locals 1
    .param p1, "webViewData"    # Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "boxClient"    # Lcom/box/boxjavalibv2/BoxClient;

    .prologue
    .line 173
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 152
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->allowShowRedirectPage:Z

    .line 153
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->startedCreateOAuth:Z

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    .line 174
    iput-object p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mwebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    .line 175
    iput-object p2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mActivity:Landroid/app/Activity;

    .line 176
    iput-object p3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mBoxClient:Lcom/box/boxjavalibv2/BoxClient;

    .line 177
    return-void
.end method

.method static synthetic access$0(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Ljava/lang/Exception;)V
    .locals 0

    .prologue
    .line 353
    invoke-direct {p0, p1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->fireExceptions(Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic access$1(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;
    .locals 1

    .prologue
    .line 151
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mwebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    return-object v0
.end method

.method static synthetic access$2(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 155
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 157
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->deviceName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/BoxClient;
    .locals 1

    .prologue
    .line 150
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mBoxClient:Lcom/box/boxjavalibv2/BoxClient;

    return-object v0
.end method

.method static synthetic access$5(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    .locals 0

    .prologue
    .line 361
    invoke-direct {p0, p1, p2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->fireEvents(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    return-void
.end method

.method private fireEvents(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    .locals 3
    .param p1, "event"    # Lcom/box/boxjavalibv2/interfaces/IAuthEvent;
    .param p2, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 362
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 367
    return-void

    .line 362
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 363
    .local v0, "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    if-eqz v0, :cond_0

    .line 364
    invoke-interface {v0, p1, p2}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    goto :goto_0
.end method

.method private fireExceptions(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 354
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 359
    return-void

    .line 354
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 355
    .local v0, "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    if-eqz v0, :cond_0

    .line 356
    invoke-interface {v0, p1}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowException(Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private getResponseValueFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .prologue
    .line 343
    new-instance v0, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;

    invoke-direct {v0, p1}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;-><init>(Ljava/lang/String;)V

    .line 344
    .local v0, "builder":Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;
    invoke-virtual {v0}, Lcom/box/restclientv2/httpclientsupport/HttpClientURIBuilder;->getQueryParams()Ljava/util/List;

    move-result-object v2

    .line 345
    .local v2, "query":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 350
    const/4 v3, 0x0

    :goto_0
    return-object v3

    .line 345
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/http/NameValuePair;

    .line 346
    .local v1, "pair":Lorg/apache/http/NameValuePair;
    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mwebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    invoke-virtual {v5}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getResponseType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 347
    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v3

    goto :goto_0
.end method

.method private startCreateOAuth(Ljava/lang/String;)V
    .locals 2
    .param p1, "code"    # Ljava/lang/String;

    .prologue
    .line 267
    new-instance v0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;

    invoke-direct {v0, p0, p1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;-><init>(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Ljava/lang/String;)V

    .line 303
    .local v0, "task":Landroid/os/AsyncTask;, "Landroid/os/AsyncTask<Lorg/apache/commons/lang/ObjectUtils$Null;Lorg/apache/commons/lang/ObjectUtils$Null;Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;>;"
    const/4 v1, 0x0

    new-array v1, v1, [Lorg/apache/commons/lang/ObjectUtils$Null;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 304
    return-void
.end method


# virtual methods
.method public addListener(Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .prologue
    .line 185
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    return-void
.end method

.method public allowShowRedirectPage()Z
    .locals 1

    .prologue
    .line 373
    iget-boolean v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->allowShowRedirectPage:Z

    return v0
.end method

.method public destroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 328
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 329
    iput-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mBoxClient:Lcom/box/boxjavalibv2/BoxClient;

    .line 330
    iput-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mActivity:Landroid/app/Activity;

    .line 331
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 255
    sget-object v0, Lcom/box/boxjavalibv2/events/OAuthEvent;->PAGE_FINISHED:Lcom/box/boxjavalibv2/events/OAuthEvent;

    new-instance v1, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;

    const-string v2, "url"

    invoke-direct {v1, v2, p2}, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->fireEvents(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    .line 256
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 7
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "favicon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 194
    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    .line 200
    const/4 v0, 0x0

    .line 202
    .local v0, "code":Ljava/lang/String;
    :try_start_0
    invoke-direct {p0, p2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->getResponseValueFromUrl(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 207
    :goto_1
    invoke-static {v0}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 208
    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_4

    .line 213
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->setStartedCreateOAuth(Z)V

    .line 214
    invoke-direct {p0, v0}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->startCreateOAuth(Ljava/lang/String;)V

    .line 216
    :cond_2
    return-void

    .line 194
    .end local v0    # "code":Ljava/lang/String;
    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 195
    .local v2, "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    if-eqz v2, :cond_0

    .line 196
    sget-object v4, Lcom/box/boxjavalibv2/events/OAuthEvent;->PAGE_STARTED:Lcom/box/boxjavalibv2/events/OAuthEvent;

    new-instance v5, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;

    const-string v6, "url"

    invoke-direct {v5, v6, p2}, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4, v5}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    goto :goto_0

    .line 204
    .end local v2    # "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    .restart local v0    # "code":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 205
    .local v1, "e":Ljava/net/URISyntaxException;
    invoke-direct {p0, v1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->fireExceptions(Ljava/lang/Exception;)V

    goto :goto_1

    .line 208
    .end local v1    # "e":Ljava/net/URISyntaxException;
    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 209
    .restart local v2    # "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    if-eqz v2, :cond_1

    .line 210
    new-instance v4, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;

    iget-object v5, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mwebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    invoke-virtual {v5}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getResponseType()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, v0}, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    goto :goto_2
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "errorCode"    # I
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "failingUrl"    # Ljava/lang/String;

    .prologue
    .line 308
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 313
    return-void

    .line 308
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 309
    .local v0, "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    if-eqz v0, :cond_0

    instance-of v2, v0, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;

    if-eqz v2, :cond_0

    .line 310
    check-cast v0, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;

    .end local v0    # "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    invoke-virtual {v0, p2, p3, p4}, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;->onError(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/HttpAuthHandler;
    .param p3, "host"    # Ljava/lang/String;
    .param p4, "realm"    # Ljava/lang/String;

    .prologue
    .line 228
    iget-object v4, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_0

    .line 231
    iget-object v4, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    .line 232
    .local v0, "factory":Landroid/view/LayoutInflater;
    sget v4, Lcom/box/boxandroidlibv2/R$layout;->boxandroidlibv2_alert_dialog_text_entry:I

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 234
    .local v3, "textEntryView":Landroid/view/View;
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mActivity:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v5, Lcom/box/boxandroidlibv2/R$string;->boxandroidlibv2_alert_dialog_text_entry:I

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 235
    sget v5, Lcom/box/boxandroidlibv2/R$string;->boxandroidlibv2_alert_dialog_ok:I

    new-instance v6, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$1;

    invoke-direct {v6, p0, v3, p2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$1;-><init>(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Landroid/view/View;Landroid/webkit/HttpAuthHandler;)V

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 243
    sget v5, Lcom/box/boxandroidlibv2/R$string;->boxandroidlibv2_alert_dialog_cancel:I

    new-instance v6, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$2;

    invoke-direct {v6, p0}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$2;-><init>(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)V

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 249
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 250
    .local v2, "loginAlert":Landroid/app/AlertDialog;
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 251
    return-void

    .line 228
    .end local v0    # "factory":Landroid/view/LayoutInflater;
    .end local v2    # "loginAlert":Landroid/app/AlertDialog;
    .end local v3    # "textEntryView":Landroid/view/View;
    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 229
    .local v1, "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    sget-object v5, Lcom/box/boxjavalibv2/events/OAuthEvent;->AUTH_REQUEST_RECEIVED:Lcom/box/boxjavalibv2/events/OAuthEvent;

    new-instance v6, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;

    invoke-direct {v6, p3, p4}, Lcom/box/boxandroidlibv2/viewlisteners/StringMessage;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v5, v6}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V

    goto :goto_0
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p3, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 317
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 322
    return-void

    .line 317
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .line 318
    .local v0, "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    if-eqz v0, :cond_0

    instance-of v2, v0, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;

    if-eqz v2, :cond_0

    .line 319
    check-cast v0, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;

    .end local v0    # "listener":Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;
    invoke-virtual {v0, p2, p3}, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;->onSslError(Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    goto :goto_0
.end method

.method public setAllowShowRedirectPage(Z)V
    .locals 0
    .param p1, "allowShowRedirectPage"    # Z

    .prologue
    .line 381
    iput-boolean p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->allowShowRedirectPage:Z

    .line 382
    return-void
.end method

.method public setDevice(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 180
    iput-object p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->deviceId:Ljava/lang/String;

    .line 181
    iput-object p2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->deviceName:Ljava/lang/String;

    .line 182
    return-void
.end method

.method setStartedCreateOAuth(Z)V
    .locals 0
    .param p1, "started"    # Z

    .prologue
    .line 189
    iput-boolean p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->startedCreateOAuth:Z

    .line 190
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 220
    iget-boolean v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->startedCreateOAuth:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->allowShowRedirectPage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 221
    const/4 v0, 0x1

    .line 223
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
