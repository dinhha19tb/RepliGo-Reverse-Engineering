.class public Lcom/microsoft/live/LiveDownloadOperation;
.super Ljava/lang/Object;
.source "LiveDownloadOperation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/LiveDownloadOperation$Builder;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/microsoft/live/ApiRequestAsync",
            "<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field

.field private contentLength:I

.field private final method:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private stream:Ljava/io/InputStream;

.field private final userState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 17
    const-class v0, Lcom/microsoft/live/LiveDownloadOperation;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveDownloadOperation;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method constructor <init>(Lcom/microsoft/live/LiveDownloadOperation$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/microsoft/live/LiveDownloadOperation$Builder;

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-static {p1}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->access$0(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    .line 72
    invoke-static {p1}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->access$1(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->method:Ljava/lang/String;

    .line 73
    invoke-static {p1}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->access$2(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->path:Ljava/lang/String;

    .line 74
    invoke-static {p1}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->access$3(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->stream:Ljava/io/InputStream;

    .line 75
    invoke-static {p1}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->access$4(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->userState:Ljava/lang/Object;

    .line 76
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 79
    iget-object v2, p0, Lcom/microsoft/live/LiveDownloadOperation;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    if-eqz v2, :cond_1

    move v0, v1

    .line 80
    .local v0, "isCancelable":Z
    :goto_0
    if-eqz v0, :cond_0

    .line 81
    iget-object v2, p0, Lcom/microsoft/live/LiveDownloadOperation;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    invoke-virtual {v2, v1}, Lcom/microsoft/live/ApiRequestAsync;->cancel(Z)Z

    .line 83
    :cond_0
    return-void

    .line 79
    .end local v0    # "isCancelable":Z
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getContentLength()I
    .locals 1

    .prologue
    .line 96
    iget v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->contentLength:I

    return v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->method:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 103
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getStream()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->stream:Ljava/io/InputStream;

    return-object v0
.end method

.method public getUserState()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 117
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation;->userState:Ljava/lang/Object;

    return-object v0
.end method

.method setContentLength(I)V
    .locals 1
    .param p1, "contentLength"    # I

    .prologue
    .line 121
    sget-boolean v0, Lcom/microsoft/live/LiveDownloadOperation;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-gez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 123
    :cond_0
    iput p1, p0, Lcom/microsoft/live/LiveDownloadOperation;->contentLength:I

    .line 124
    return-void
.end method

.method setStream(Ljava/io/InputStream;)V
    .locals 1
    .param p1, "stream"    # Ljava/io/InputStream;

    .prologue
    .line 127
    sget-boolean v0, Lcom/microsoft/live/LiveDownloadOperation;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 129
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveDownloadOperation;->stream:Ljava/io/InputStream;

    .line 130
    return-void
.end method
