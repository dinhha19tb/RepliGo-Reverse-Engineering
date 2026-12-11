.class public abstract Lcom/box/boxandroidlibv2/viewlisteners/OAuthWebViewListener;
.super Ljava/lang/Object;
.source "OAuthWebViewListener.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IAuthFlowListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onAuthFlowEvent(Lcom/box/boxjavalibv2/interfaces/IAuthEvent;Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
.end method

.method public abstract onAuthFlowException(Ljava/lang/Exception;)V
.end method

.method public abstract onAuthFlowMessage(Lcom/box/boxjavalibv2/interfaces/IAuthFlowMessage;)V
.end method

.method public abstract onError(ILjava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onSslError(Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
.end method
