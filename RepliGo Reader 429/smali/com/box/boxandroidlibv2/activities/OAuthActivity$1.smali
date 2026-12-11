.class Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;
.super Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;
.source "OAuthActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/boxandroidlibv2/activities/OAuthActivity;->getOAuthFlowListener()Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;


# direct methods
.method constructor <init>(Lcom/box/boxandroidlibv2/activities/OAuthActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    .line 82
    invoke-direct {p0}, Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    .locals 3
    .param p1, "event"    # Lcom/box/boxjavalibv2/interfaces/IAuthEvent;
    .param p2, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 94
    sget-object v1, Lcom/box/boxjavalibv2/events/OAuthEvent;->OAUTH_CREATED:Lcom/box/boxjavalibv2/events/OAuthEvent;

    if-ne p1, v1, :cond_0

    .line 95
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 96
    .local v0, "intent":Landroid/content/Intent;
    const-string v2, "boxAndroidClient_oauth"

    invoke-interface {p2}, Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 97
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->setResult(ILandroid/content/Intent;)V

    .line 98
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->finish()V

    .line 100
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method public onAuthFlowException(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 86
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 87
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "exception"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->setResult(ILandroid/content/Intent;)V

    .line 89
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->finish()V

    .line 90
    return-void
.end method

.method public onAuthFlowMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
    .locals 0
    .param p1, "message"    # Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;

    .prologue
    .line 117
    return-void
.end method

.method public onError(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "errorCode"    # I
    .param p2, "description"    # Ljava/lang/String;
    .param p3, "failingUrl"    # Ljava/lang/String;

    .prologue
    .line 109
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 110
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "exception"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->setResult(ILandroid/content/Intent;)V

    .line 112
    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/OAuthActivity$1;->this$0:Lcom/box/boxandroidlibv2/activities/OAuthActivity;

    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/activities/OAuthActivity;->finish()V

    .line 113
    return-void
.end method

.method public onSslError(Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0
    .param p1, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p2, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 104
    invoke-virtual {p1}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 105
    return-void
.end method
