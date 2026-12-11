.class Lcom/microsoft/live/LiveDownloadOperation$Builder;
.super Ljava/lang/Object;
.source "LiveDownloadOperation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveDownloadOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/microsoft/live/ApiRequestAsync",
            "<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field

.field private final method:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private stream:Ljava/io/InputStream;

.field private userState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 18
    const-class v0, Lcom/microsoft/live/LiveDownloadOperation;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    sget-boolean v0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 27
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 29
    :cond_1
    iput-object p1, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->method:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->path:Ljava/lang/String;

    .line 31
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Lcom/microsoft/live/ApiRequestAsync;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    return-object v0
.end method

.method static synthetic access$1(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->method:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->path:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->stream:Ljava/io/InputStream;

    return-object v0
.end method

.method static synthetic access$4(Lcom/microsoft/live/LiveDownloadOperation$Builder;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->userState:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveDownloadOperation$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequestAsync",
            "<",
            "Ljava/io/InputStream;",
            ">;)",
            "Lcom/microsoft/live/LiveDownloadOperation$Builder;"
        }
    .end annotation

    .prologue
    .line 40
    .local p1, "apiRequestAsync":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Ljava/io/InputStream;>;"
    sget-boolean v0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 42
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    .line 43
    return-object p0
.end method

.method public build()Lcom/microsoft/live/LiveDownloadOperation;
    .locals 1

    .prologue
    .line 47
    new-instance v0, Lcom/microsoft/live/LiveDownloadOperation;

    invoke-direct {v0, p0}, Lcom/microsoft/live/LiveDownloadOperation;-><init>(Lcom/microsoft/live/LiveDownloadOperation$Builder;)V

    return-object v0
.end method

.method public stream(Ljava/io/InputStream;)Lcom/microsoft/live/LiveDownloadOperation$Builder;
    .locals 1
    .param p1, "stream"    # Ljava/io/InputStream;

    .prologue
    .line 51
    sget-boolean v0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 53
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->stream:Ljava/io/InputStream;

    .line 54
    return-object p0
.end method

.method public userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation$Builder;
    .locals 0
    .param p1, "userState"    # Ljava/lang/Object;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/microsoft/live/LiveDownloadOperation$Builder;->userState:Ljava/lang/Object;

    .line 59
    return-object p0
.end method
