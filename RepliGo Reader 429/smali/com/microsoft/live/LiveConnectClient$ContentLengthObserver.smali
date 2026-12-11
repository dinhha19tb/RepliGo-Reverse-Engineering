.class Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"

# interfaces
.implements Lcom/microsoft/live/ApiRequest$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveConnectClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ContentLengthObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/microsoft/live/ApiRequest$Observer;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final operation:Lcom/microsoft/live/LiveDownloadOperation;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 68
    const-class v0, Lcom/microsoft/live/LiveConnectClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveDownloadOperation;)V
    .locals 1
    .param p1, "operation"    # Lcom/microsoft/live/LiveDownloadOperation;

    .prologue
    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 74
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    .line 75
    return-void
.end method


# virtual methods
.method public onComplete(Lorg/apache/http/HttpResponse;)V
    .locals 3
    .param p1, "response"    # Lorg/apache/http/HttpResponse;

    .prologue
    .line 79
    const-string v2, "Content-Length"

    invoke-interface {p1, v2}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v1

    .line 82
    .local v1, "header":Lorg/apache/http/Header;
    if-nez v1, :cond_0

    .line 89
    :goto_0
    return-void

    .line 86
    :cond_0
    invoke-interface {v1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 88
    .local v0, "contentLength":I
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;->operation:Lcom/microsoft/live/LiveDownloadOperation;

    invoke-virtual {v2, v0}, Lcom/microsoft/live/LiveDownloadOperation;->setContentLength(I)V

    goto :goto_0
.end method
