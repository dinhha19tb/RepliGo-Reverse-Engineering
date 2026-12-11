.class Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;
.super Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;
.source "LiveAuthClient.java"

# interfaces
.implements Lcom/microsoft/live/OAuthRequestObserver;
.implements Lcom/microsoft/live/OAuthResponseVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ListenerCallerObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/microsoft/live/LiveAuthClient;


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveAuthClient;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
    .locals 0
    .param p2, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p3, "userState"    # Ljava/lang/Object;

    .prologue
    .line 95
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->this$0:Lcom/microsoft/live/LiveAuthClient;

    .line 96
    invoke-direct {p0, p2, p3}, Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;-><init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 97
    return-void
.end method


# virtual methods
.method public onException(Lcom/microsoft/live/LiveAuthException;)V
    .locals 3
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;

    .prologue
    .line 101
    new-instance v0, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;

    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->listener:Lcom/microsoft/live/LiveAuthListener;

    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->userState:Ljava/lang/Object;

    invoke-direct {v0, v1, v2, p1}, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;-><init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;Lcom/microsoft/live/LiveAuthException;)V

    invoke-virtual {v0}, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;->run()V

    .line 102
    return-void
.end method

.method public onResponse(Lcom/microsoft/live/OAuthResponse;)V
    .locals 0
    .param p1, "response"    # Lcom/microsoft/live/OAuthResponse;

    .prologue
    .line 106
    invoke-interface {p1, p0}, Lcom/microsoft/live/OAuthResponse;->accept(Lcom/microsoft/live/OAuthResponseVisitor;)V

    .line 107
    return-void
.end method

.method public visit(Lcom/microsoft/live/OAuthErrorResponse;)V
    .locals 7
    .param p1, "response"    # Lcom/microsoft/live/OAuthErrorResponse;

    .prologue
    .line 111
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthErrorResponse;->getError()Lcom/microsoft/live/OAuth$ErrorType;

    move-result-object v4

    invoke-virtual {v4}, Lcom/microsoft/live/OAuth$ErrorType;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 112
    .local v0, "error":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthErrorResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v1

    .line 113
    .local v1, "errorDescription":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/microsoft/live/OAuthErrorResponse;->getErrorUri()Ljava/lang/String;

    move-result-object v2

    .line 114
    .local v2, "errorUri":Ljava/lang/String;
    new-instance v3, Lcom/microsoft/live/LiveAuthException;

    invoke-direct {v3, v0, v1, v2}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    .local v3, "exception":Lcom/microsoft/live/LiveAuthException;
    new-instance v4, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;

    iget-object v5, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->listener:Lcom/microsoft/live/LiveAuthListener;

    iget-object v6, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->userState:Ljava/lang/Object;

    invoke-direct {v4, v5, v6, v3}, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;-><init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;Lcom/microsoft/live/LiveAuthException;)V

    invoke-virtual {v4}, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;->run()V

    .line 119
    return-void
.end method

.method public visit(Lcom/microsoft/live/OAuthSuccessfulResponse;)V
    .locals 5
    .param p1, "response"    # Lcom/microsoft/live/OAuthSuccessfulResponse;

    .prologue
    .line 123
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->this$0:Lcom/microsoft/live/LiveAuthClient;

    invoke-static {v0}, Lcom/microsoft/live/LiveAuthClient;->access$0(Lcom/microsoft/live/LiveAuthClient;)Lcom/microsoft/live/LiveConnectSession;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/microsoft/live/LiveConnectSession;->loadFromOAuthResponse(Lcom/microsoft/live/OAuthSuccessfulResponse;)V

    .line 125
    new-instance v0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;

    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->listener:Lcom/microsoft/live/LiveAuthListener;

    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->userState:Ljava/lang/Object;

    sget-object v3, Lcom/microsoft/live/LiveStatus;->CONNECTED:Lcom/microsoft/live/LiveStatus;

    iget-object v4, p0, Lcom/microsoft/live/LiveAuthClient$ListenerCallerObserver;->this$0:Lcom/microsoft/live/LiveAuthClient;

    invoke-static {v4}, Lcom/microsoft/live/LiveAuthClient;->access$0(Lcom/microsoft/live/LiveAuthClient;)Lcom/microsoft/live/LiveConnectSession;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;-><init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;)V

    invoke-virtual {v0}, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->run()V

    .line 126
    return-void
.end method
