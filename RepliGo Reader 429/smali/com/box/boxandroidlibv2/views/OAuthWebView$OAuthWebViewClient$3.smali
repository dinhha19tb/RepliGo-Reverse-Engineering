.class Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;
.super Landroid/os/AsyncTask;
.source "OAuthWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->startCreateOAuth(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Lorg/apache/commons/lang/ObjectUtils$Null;",
        "Lorg/apache/commons/lang/ObjectUtils$Null;",
        "Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

.field private final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    iput-object p2, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->val$code:Ljava/lang/String;

    .line 267
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lorg/apache/commons/lang/ObjectUtils$Null;)Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    .locals 7
    .param p1, "params"    # [Lorg/apache/commons/lang/ObjectUtils$Null;

    .prologue
    .line 271
    const/4 v1, 0x0

    .line 273
    .local v1, "oauth":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    :try_start_0
    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->val$code:Ljava/lang/String;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$1(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getClientId()Ljava/lang/String;

    move-result-object v4

    .line 274
    iget-object v5, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v5}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$1(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getClientSecret()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v6}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$1(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/box/boxjavalibv2/authorization/OAuthWebViewData;->getRedirectUrl()Ljava/lang/String;

    move-result-object v6

    .line 273
    invoke-static {v3, v4, v5, v6}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->createOAuthRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;

    move-result-object v2

    .line 275
    .local v2, "requestObj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$2(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$3(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 276
    const-string v3, "device_id"

    iget-object v4, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$2(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 277
    const-string v3, "device_name"

    iget-object v4, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$3(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;->put(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 279
    :cond_0
    iget-object v3, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$4(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/BoxClient;

    move-result-object v3

    invoke-virtual {v3}, Lcom/box/boxjavalibv2/BoxClient;->getOAuthManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxOAuthManager;->createOAuth(Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    .end local v1    # "oauth":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    check-cast v1, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 284
    .end local v2    # "requestObj":Lcom/box/boxjavalibv2/requests/requestobjects/BoxOAuthRequestObject;
    .restart local v1    # "oauth":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    :goto_0
    return-object v1

    .line 281
    .end local v1    # "oauth":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    :catch_0
    move-exception v0

    .line 282
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    .restart local v1    # "oauth":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    goto :goto_0
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Lorg/apache/commons/lang/ObjectUtils$Null;

    invoke-virtual {p0, p1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->doInBackground([Lorg/apache/commons/lang/ObjectUtils$Null;)Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;)V
    .locals 6
    .param p1, "result"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    .prologue
    .line 289
    if-eqz p1, :cond_0

    .line 291
    :try_start_0
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->setStartedCreateOAuth(Z)V

    .line 292
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    sget-object v2, Lcom/box/boxjavalibv2/events/OAuthEvent;->OAUTH_CREATED:Lcom/box/boxjavalibv2/events/OAuthEvent;

    new-instance v3, Lcom/box/boxjavalibv2/authorization/OAuthDataMessage;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$4(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/BoxClient;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxjavalibv2/BoxClient;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v4

    iget-object v5, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    invoke-static {v5}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$4(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;)Lcom/box/boxjavalibv2/BoxClient;

    move-result-object v5

    invoke-virtual {v5}, Lcom/box/boxjavalibv2/BoxClient;->getResourceHub()Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;

    move-result-object v5

    invoke-direct {v3, p1, v4, v5}, Lcom/box/boxjavalibv2/authorization/OAuthDataMessage;-><init>(Lcom/box/boxjavalibv2/dao/BoxOAuthToken;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;)V

    invoke-static {v1, v2, v3}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$5(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 301
    :goto_0
    return-void

    .line 294
    :catch_0
    move-exception v0

    .line 295
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    new-instance v2, Lcom/box/boxandroidlibv2/exceptions/BoxAndroidLibException;

    invoke-direct {v2, v0}, Lcom/box/boxandroidlibv2/exceptions/BoxAndroidLibException;-><init>(Ljava/lang/Exception;)V

    invoke-static {v1, v2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$0(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Ljava/lang/Exception;)V

    goto :goto_0

    .line 299
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    iget-object v1, p0, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->this$1:Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;

    new-instance v2, Lcom/box/boxandroidlibv2/exceptions/BoxAndroidLibException;

    invoke-direct {v2}, Lcom/box/boxandroidlibv2/exceptions/BoxAndroidLibException;-><init>()V

    invoke-static {v1, v2}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;->access$0(Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    invoke-virtual {p0, p1}, Lcom/box/boxandroidlibv2/views/OAuthWebView$OAuthWebViewClient$3;->onPostExecute(Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;)V

    return-void
.end method
