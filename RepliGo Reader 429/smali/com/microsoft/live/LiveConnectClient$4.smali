.class Lcom/microsoft/live/LiveConnectClient$4;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Ljava/beans/PropertyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/microsoft/live/LiveConnectClient;-><init>(Lcom/microsoft/live/LiveConnectSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/microsoft/live/LiveConnectClient;


# direct methods
.method constructor <init>(Lcom/microsoft/live/LiveConnectClient;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$4;->this$0:Lcom/microsoft/live/LiveConnectClient;

    .line 628
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public propertyChange(Ljava/beans/PropertyChangeEvent;)V
    .locals 3
    .param p1, "event"    # Ljava/beans/PropertyChangeEvent;

    .prologue
    .line 631
    invoke-virtual {p1}, Ljava/beans/PropertyChangeEvent;->getNewValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 633
    .local v0, "newValue":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 634
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$4;->this$0:Lcom/microsoft/live/LiveConnectClient;

    sget-object v2, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_OUT:Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-static {v1, v2}, Lcom/microsoft/live/LiveConnectClient;->access$2(Lcom/microsoft/live/LiveConnectClient;Lcom/microsoft/live/LiveConnectClient$SessionState;)V

    .line 638
    :goto_0
    return-void

    .line 636
    :cond_0
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$4;->this$0:Lcom/microsoft/live/LiveConnectClient;

    sget-object v2, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_IN:Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-static {v1, v2}, Lcom/microsoft/live/LiveConnectClient;->access$2(Lcom/microsoft/live/LiveConnectClient;Lcom/microsoft/live/LiveConnectClient$SessionState;)V

    goto :goto_0
.end method
