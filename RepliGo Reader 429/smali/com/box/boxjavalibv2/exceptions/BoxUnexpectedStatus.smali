.class public Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;
.super Lcom/box/boxjavalibv2/dao/BoxServerError;
.source "BoxUnexpectedStatus.java"


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1, "status"    # I

    .prologue
    .line 11
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxServerError;-><init>()V

    .line 12
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/exceptions/BoxUnexpectedStatus;->setStatus(Ljava/lang/Integer;)V

    .line 13
    return-void
.end method
