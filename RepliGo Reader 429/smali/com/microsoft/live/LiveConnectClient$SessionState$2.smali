.class enum Lcom/microsoft/live/LiveConnectClient$SessionState$2;
.super Lcom/microsoft/live/LiveConnectClient$SessionState;
.source "LiveConnectClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient$SessionState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 279
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/microsoft/live/LiveConnectClient$SessionState;-><init>(Ljava/lang/String;ILcom/microsoft/live/LiveConnectClient$SessionState;)V

    .line 1
    return-void
.end method


# virtual methods
.method public check()V
    .locals 2

    .prologue
    .line 282
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The user has is logged out."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
