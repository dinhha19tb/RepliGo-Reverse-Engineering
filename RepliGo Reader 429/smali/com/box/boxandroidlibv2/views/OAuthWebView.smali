.class public Lcom/box/boxandroidlibv2/views/OAuthWebView;
.super Landroid/webkit/WebView;
.source "OAuthWebView.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IAuthFlowUI;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;
    }
.end annotation


# instance fields
.field private allowShowingRedirectPage:Z

.field private deviceId:Ljava/lang/String;

.field private deviceName:Ljava/lang/String;

.field private mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

.field private mWebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 72
    invoke-direct {p0, p1, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 53
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->allowShowingRedirectPage:Z

    .line 73
    return-void
.end method


# virtual methods
.method public allowShowRedirectPage()Z
    .locals 1

    .prologue
    .line 134
    iget-boolean v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->allowShowingRedirectPage:Z

    return v0
.end method

.method public authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;

    .prologue
    .line 100
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-virtual {v1, p1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->addListener(Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;)V

    .line 103
    :try_start_0
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->buildUrl()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :cond_0
    :goto_0
    return-void

    .line 105
    :catch_0
    move-exception v0

    .line 106
    .local v0, "e":Ljava/net/URISyntaxException;
    if-eqz p1, :cond_0

    .line 107
    invoke-interface {p1, v0}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;->onAuthFlowException(Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method public destroy()V
    .locals 1

    .prologue
    .line 126
    invoke-super {p0}, Landroid/webkit/WebView;->destroy()V

    .line 127
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-virtual {v0}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->destroy()V

    .line 128
    return-void
.end method

.method public initializeAuthFlow(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "activity"    # Ljava/lang/Object;
    .param p2, "clientId"    # Ljava/lang/String;
    .param p3, "clientSecret"    # Ljava/lang/String;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetJavaScriptEnabled"
        }
    .end annotation

    .prologue
    .line 88
    new-instance v1, Lcom/box/boxandroidlibv2/jsonparsing/AndroidBoxResourceHub;

    invoke-direct {v1}, Lcom/box/boxandroidlibv2/jsonparsing/AndroidBoxResourceHub;-><init>()V

    .line 89
    .local v1, "hub":Lcom/box/boxandroidlibv2/jsonparsing/AndroidBoxResourceHub;
    new-instance v0, Lcom/box/boxandroidlibv2/BoxAndroidClient;

    new-instance v2, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;

    invoke-direct {v2, v1}, Lcom/box/boxjavalibv2/jsonparsing/BoxJSONParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-direct {v0, p2, p3, v1, v2}, Lcom/box/boxandroidlibv2/BoxAndroidClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 90
    .local v0, "boxClient":Lcom/box/boxandroidlibv2/BoxAndroidClient;
    new-instance v2, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    invoke-virtual {v0}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getOAuthDataController()Lcom/box/boxjavalibv2/authorization/OAuthDataController;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;-><init>(Lcom/box/boxjavalibv2/authorization/OAuthDataController;)V

    iput-object v2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    .line 91
    new-instance v2, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    check-cast p1, Landroid/app/Activity;

    .end local p1    # "activity":Ljava/lang/Object;
    invoke-direct {v2, v3, p1, v0}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;-><init>(Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;Landroid/app/Activity;Lcom/box/boxjavalibv2/BoxClient;)V

    iput-object v2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    .line 92
    iget-object v2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->allowShowRedirectPage()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->setAllowShowRedirectPage(Z)V

    .line 93
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 94
    iget-object v2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-virtual {p0, v2}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 95
    iget-object v2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->deviceId:Ljava/lang/String;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->deviceName:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->setDevice(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    return-void
.end method

.method public setAllowShowingRedirectPage(Z)V
    .locals 0
    .param p1, "allowShowingRedirectPage"    # Z

    .prologue
    .line 142
    iput-boolean p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->allowShowingRedirectPage:Z

    .line 143
    return-void
.end method

.method public setDevice(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 113
    iput-object p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->deviceId:Ljava/lang/String;

    .line 114
    iput-object p2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->deviceName:Ljava/lang/String;

    .line 115
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebClient:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-virtual {v0, p1, p2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->setDevice(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_0
    return-void
.end method

.method public setOptionalState(Ljava/lang/String;)V
    .locals 1
    .param p1, "optionalState"    # Ljava/lang/String;

    .prologue
    .line 82
    iget-object v0, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView;->mWebViewData:Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->setOptionalState(Ljava/lang/String;)V

    .line 83
    return-void
.end method
