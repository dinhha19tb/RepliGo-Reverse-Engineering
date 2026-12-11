.class Lcom/microsoft/live/LiveAuthClient$2;
.super Ljava/lang/Object;
.source "LiveAuthClient.java"

# interfaces
.implements Lcom/microsoft/live/OAuthRequestObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/microsoft/live/LiveAuthClient;->login(Landroid/app/Activity;Ljava/lang/Iterable;Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/microsoft/live/LiveAuthClient;


# direct methods
.method constructor <init>(Lcom/microsoft/live/LiveAuthClient;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthClient$2;->this$0:Lcom/microsoft/live/LiveAuthClient;

    .line 495
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Lcom/microsoft/live/LiveAuthException;)V
    .locals 2
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;

    .prologue
    .line 498
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$2;->this$0:Lcom/microsoft/live/LiveAuthClient;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/microsoft/live/LiveAuthClient;->access$3(Lcom/microsoft/live/LiveAuthClient;Z)V

    .line 499
    return-void
.end method

.method public onResponse(Lcom/microsoft/live/OAuthResponse;)V
    .locals 2
    .param p1, "response"    # Lcom/microsoft/live/OAuthResponse;

    .prologue
    .line 503
    iget-object v0, p0, Lcom/microsoft/live/LiveAuthClient$2;->this$0:Lcom/microsoft/live/LiveAuthClient;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/microsoft/live/LiveAuthClient;->access$3(Lcom/microsoft/live/LiveAuthClient;Z)V

    .line 504
    return-void
.end method
