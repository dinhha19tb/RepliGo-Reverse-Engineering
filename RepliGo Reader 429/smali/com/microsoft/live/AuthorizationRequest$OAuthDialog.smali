.class Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;
.super Landroid/app/Dialog;
.source "AuthorizationRequest.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/AuthorizationRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OAuthDialog"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final requestUri:Landroid/net/Uri;

.field final synthetic this$0:Lcom/microsoft/live/AuthorizationRequest;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 53
    const-class v0, Lcom/microsoft/live/AuthorizationRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/AuthorizationRequest;Landroid/net/Uri;)V
    .locals 2
    .param p2, "requestUri"    # Landroid/net/Uri;

    .prologue
    .line 179
    iput-object p1, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->this$0:Lcom/microsoft/live/AuthorizationRequest;

    .line 180
    invoke-static {p1}, Lcom/microsoft/live/AuthorizationRequest;->access$2(Lcom/microsoft/live/AuthorizationRequest;)Landroid/app/Activity;

    move-result-object v0

    const v1, 0x1030010

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 181
    invoke-static {p1}, Lcom/microsoft/live/AuthorizationRequest;->access$2(Lcom/microsoft/live/AuthorizationRequest;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->setOwnerActivity(Landroid/app/Activity;)V

    .line 183
    sget-boolean v0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 184
    :cond_0
    iput-object p2, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->requestUri:Landroid/net/Uri;

    .line 185
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;)Lcom/microsoft/live/AuthorizationRequest;
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->this$0:Lcom/microsoft/live/AuthorizationRequest;

    return-object v0
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 190
    new-instance v0, Lcom/microsoft/live/LiveAuthException;

    const-string v1, "The user cancelled the login operation."

    invoke-direct {v0, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;)V

    .line 191
    .local v0, "exception":Lcom/microsoft/live/LiveAuthException;
    iget-object v1, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->this$0:Lcom/microsoft/live/AuthorizationRequest;

    invoke-virtual {v1, v0}, Lcom/microsoft/live/AuthorizationRequest;->onException(Lcom/microsoft/live/LiveAuthException;)V

    .line 192
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v6, 0x0

    const/4 v5, -0x1

    .line 196
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 198
    invoke-virtual {p0, p0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 200
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 201
    .local v0, "content":Landroid/widget/FrameLayout;
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    .local v3, "webViewContainer":Landroid/widget/LinearLayout;
    new-instance v2, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 204
    .local v2, "webView":Landroid/webkit/WebView;
    new-instance v4, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;

    invoke-direct {v4, p0}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog$AuthorizationWebViewClient;-><init>(Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;)V

    invoke-virtual {v2, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 206
    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 207
    .local v1, "webSettings":Landroid/webkit/WebSettings;
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 209
    iget-object v4, p0, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->requestUri:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 210
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    .line 211
    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 210
    invoke-virtual {v2, v4}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    invoke-virtual {v2, v6}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 214
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 217
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 218
    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 220
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->forceLayout()V

    .line 221
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->forceLayout()V

    .line 224
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 223
    invoke-virtual {p0, v0, v4}, Lcom/microsoft/live/AuthorizationRequest$OAuthDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    return-void
.end method
