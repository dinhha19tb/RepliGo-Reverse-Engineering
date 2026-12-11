.class Lcom/microsoft/live/LiveConnectClient$OperationObserver;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/ApiRequestAsync$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OperationObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/microsoft/live/ApiRequestAsync$Observer",
        "<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final listener:Lcom/microsoft/live/LiveOperationListener;

.field private final operation:Lcom/microsoft/live/LiveOperation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 232
    const-class v0, Lcom/microsoft/live/LiveConnectClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveOperationListener;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveOperation;
    .param p2, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 240
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    if-nez p2, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 242
    :cond_1
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->operation:Lcom/microsoft/live/LiveOperation;

    .line 243
    iput-object p2, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->listener:Lcom/microsoft/live/LiveOperationListener;

    .line 244
    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->onComplete(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onComplete(Lorg/json/JSONObject;)V
    .locals 2
    .param p1, "result"    # Lorg/json/JSONObject;

    .prologue
    .line 248
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/LiveOperation;->setResult(Lorg/json/JSONObject;)V

    .line 249
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->listener:Lcom/microsoft/live/LiveOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-interface {v0, v1}, Lcom/microsoft/live/LiveOperationListener;->onComplete(Lcom/microsoft/live/LiveOperation;)V

    .line 250
    return-void
.end method

.method public onError(Lcom/microsoft/live/LiveOperationException;)V
    .locals 2
    .param p1, "e"    # Lcom/microsoft/live/LiveOperationException;

    .prologue
    .line 254
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->listener:Lcom/microsoft/live/LiveOperationListener;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->operation:Lcom/microsoft/live/LiveOperation;

    invoke-interface {v0, p1, v1}, Lcom/microsoft/live/LiveOperationListener;->onError(Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperation;)V

    .line 255
    return-void
.end method
