.class Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;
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
    name = "AuthCompleteRunnable"
.end annotation


# instance fields
.field private final session:Lcom/microsoft/live/LiveConnectSession;

.field private final status:Lcom/microsoft/live/LiveStatus;


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;)V
    .locals 0
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p2, "userState"    # Ljava/lang/Object;
    .param p3, "status"    # Lcom/microsoft/live/LiveStatus;
    .param p4, "session"    # Lcom/microsoft/live/LiveConnectSession;

    .prologue
    .line 45
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;-><init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V

    .line 46
    iput-object p3, p0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->status:Lcom/microsoft/live/LiveStatus;

    .line 47
    iput-object p4, p0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->session:Lcom/microsoft/live/LiveConnectSession;

    .line 48
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 52
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->listener:Lcom/microsoft/live/LiveAuthListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->status:Lcom/microsoft/live/LiveStatus;

    iget-object v2, p0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v3, p0, Lcom/microsoft/live/LiveAuthClient$AuthCompleteRunnable;->userState:Ljava/lang/Object;

    invoke-interface {v0, v1, v2, v3}, Lcom/microsoft/live/LiveAuthListener;->onAuthComplete(Lcom/microsoft/live/LiveStatus;Lcom/microsoft/live/LiveConnectSession;Ljava/lang/Object;)V

    .line 53
    return-void
.end method
