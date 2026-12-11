.class public Lcom/box/boxandroidlibv2/activities/OAuthActivity;
.super Landroid/app/Activity;
.source "OAuthActivity.java"


# static fields
.field private static final ALLOW_LOAD_REDIRECT_PAGE:Ljava/lang/String; = "allowloadredirectpage"

.field public static final BOX_CLIENT_OAUTH:Ljava/lang/String; = "boxAndroidClient_oauth"

.field public static final BOX_DEVICE_ID:Ljava/lang/String; = "boxdeviceid"

.field public static final BOX_DEVICE_NAME:Ljava/lang/String; = "boxdevicename"

.field private static final CLIENT_ID:Ljava/lang/String; = "clientId"

.field private static final CLIENT_SECRET:Ljava/lang/String; = "clientSecret"

.field public static final ERROR_MESSAGE:Ljava/lang/String; = "exception"


# instance fields
.field private oauthView:Lcom/box/boxandroidlibv2/views/OAuthWebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static createOAuthActivityIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;

    .prologue
    .line 134
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 135
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "clientId"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 136
    const-string v1, "clientSecret"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 137
    return-object v0
.end method

.method public static createOAuthActivityIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .param p3, "allowShowRedirectPage"    # Z

    .prologue
    .line 154
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 155
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "clientId"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    const-string v1, "clientSecret"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 157
    const-string v1, "allowloadredirectpage"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 158
    return-object v0
.end method

.method private getOAuthFlowListener()Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;
    .locals 1

    .prologue
    .line 82
    new-instance v0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;

    invoke-direct {v0, p0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;-><init>(Lcom/box/boxandroidlibv2/activities/OAuthActivity;)V

    return-object v0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 42
    sget v0, Lcom/box/boxandroidlibv2/R$layout;->boxandroidlibv2_activity_oauth:I

    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->setContentView(I)V

    .line 44
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    .line 45
    .local v6, "intent":Landroid/content/Intent;
    const-string v0, "clientId"

    invoke-virtual {v6, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 46
    .local v1, "clientId":Ljava/lang/String;
    const-string v0, "clientSecret"

    invoke-virtual {v6, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 47
    .local v2, "clientSecret":Ljava/lang/String;
    const-string v0, "boxdeviceid"

    invoke-virtual {v6, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 48
    .local v4, "deviceId":Ljava/lang/String;
    const-string v0, "boxdevicename"

    invoke-virtual {v6, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 49
    .local v5, "deviceName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v7, "allowloadredirectpage"

    const/4 v8, 0x1

    invoke-virtual {v0, v7, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    .local v3, "allowShowRedirect":Z
    move-object v0, p0

    .line 50
    invoke-virtual/range {v0 .. v5}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->startOAuth(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method protected startOAuth(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "clientId"    # Ljava/lang/String;
    .param p2, "clientSecret"    # Ljava/lang/String;
    .param p3, "allowShowRedirect"    # Z
    .param p4, "deviceId"    # Ljava/lang/String;
    .param p5, "deviceName"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 63
    new-instance v0, Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-direct {v0, p1, p2, v1, v1}, Lcom/box/boxandroidlibv2/BoxAndroidClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 64
    .local v0, "boxClient":Lcom/box/boxandroidlibv2/BoxAndroidClient;
    sget v1, Lcom/box/boxandroidlibv2/R$id;->oauthview:I

    invoke-virtual {p0, v1}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/box/boxandroidlibv2/views/OAuthWebView;

    iput-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->oauthView:Lcom/box/boxandroidlibv2/views/OAuthWebView;

    .line 65
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->oauthView:Lcom/box/boxandroidlibv2/views/OAuthWebView;

    invoke-virtual {v1, p3}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->setAllowShowingRedirectPage(Z)V

    .line 66
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->oauthView:Lcom/box/boxandroidlibv2/views/OAuthWebView;

    invoke-virtual {v1, p0, p1, p2}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->initializeAuthFlow(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-static {p4}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p5}, Lorg/apache/commons/lang/StringUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->oauthView:Lcom/box/boxandroidlibv2/views/OAuthWebView;

    invoke-virtual {v1, p4, p5}, Lcom/box/boxandroidlibv2/views/OAuthWebView;->setDevice(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_0
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->oauthView:Lcom/box/boxandroidlibv2/views/OAuthWebView;

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->getOAuthFlowListener()Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthFlowUI;ZLcom/box/boxjavalibv2/interfaces/IAuthFlowListener;)V

    .line 72
    return-void
.end method
