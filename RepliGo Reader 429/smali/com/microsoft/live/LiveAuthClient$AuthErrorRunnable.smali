.class Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;
.super Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;
.source "LiveAuthClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AuthErrorRunnable"
.end annotation


# instance fields
.field private final exception:Lcom/microsoft/live/LiveAuthException;


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;Lcom/microsoft/live/LiveAuthException;)V
    .locals 0
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p2, "userState"    # Ljava/lang/Object;
    .param p3, "exception"    # Lcom/microsoft/live/LiveAuthException;

    .prologue
    .line 63
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;-><init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 64
    iput-object p3, p0, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;->exception:Lcom/microsoft/live/LiveAuthException;

    .line 65
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 69
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;->listener:Lcom/microsoft/live/LiveAuthListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;->exception:Lcom/microsoft/live/LiveAuthException;

    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient$AuthErrorRunnable;->userState:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Lcom/microsoft/live/LiveAuthListener;->onAuthError(Lcom/microsoft/live/LiveAuthException;Ljava/lang/Object;)V

    .line 70
    return-void
.end method
