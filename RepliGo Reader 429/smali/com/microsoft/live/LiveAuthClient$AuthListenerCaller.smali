.class abstract Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;
.super Ljava/lang/Object;
.source "LiveAuthClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "AuthListenerCaller"
.end annotation


# instance fields
.field protected final listener:Lcom/microsoft/live/LiveAuthListener;

.field protected final userState:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/microsoft/live/LiveAuthListener;Ljava/lang/Object;)V
    .locals 0
    .param p1, "listener"    # Lcom/microsoft/live/LiveAuthListener;
    .param p2, "userState"    # Ljava/lang/Object;

    .prologue
    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;->listener:Lcom/microsoft/live/LiveAuthListener;

    .line 80
    iput-object p2, p0, Lcom/microsoft/live/LiveAuthClient$AuthListenerCaller;->userState:Ljava/lang/Object;

    .line 81
    return-void
.end method
