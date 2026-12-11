.class Lcom/microsoft/live/LiveOperation$Builder;
.super Ljava/lang/Object;
.source "LiveOperation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/LiveOperation;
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
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final method:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private result:Lorg/json/JSONObject;

.field private userState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 18
    const-class v0, Lcom/microsoft/live/LiveOperation;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveOperation$Builder;->$assertionsDisabled:Z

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
    sget-boolean v0, Lcom/microsoft/live/LiveOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 27
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 29
    :cond_1
    iput-object p1, p0, Lcom/microsoft/live/LiveOperation$Builder;->method:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/microsoft/live/LiveOperation$Builder;->path:Ljava/lang/String;

    .line 31
    return-void
.end method

.method static synthetic access$0(Lcom/microsoft/live/LiveOperation$Builder;)Lcom/microsoft/live/ApiRequestAsync;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation$Builder;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    return-object v0
.end method

.method static synthetic access$1(Lcom/microsoft/live/LiveOperation$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation$Builder;->method:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/microsoft/live/LiveOperation$Builder;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation$Builder;->path:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3(Lcom/microsoft/live/LiveOperation$Builder;)Lorg/json/JSONObject;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation$Builder;->result:Lorg/json/JSONObject;

    return-object v0
.end method

.method static synthetic access$4(Lcom/microsoft/live/LiveOperation$Builder;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation$Builder;->userState:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveOperation$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequestAsync",
            "<",
            "Lorg/json/JSONObject;",
            ">;)",
            "Lcom/microsoft/live/LiveOperation$Builder;"
        }
    .end annotation

    .prologue
    .line 40
    .local p1, "apiRequestAsync":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Lorg/json/JSONObject;>;"
    sget-boolean v0, Lcom/microsoft/live/LiveOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 42
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveOperation$Builder;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    .line 43
    return-object p0
.end method

.method public build()Lcom/microsoft/live/LiveOperation;
    .locals 2

    .prologue
    .line 47
    new-instance v0, Lcom/microsoft/live/LiveOperation;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/microsoft/live/LiveOperation;-><init>(Lcom/microsoft/live/LiveOperation$Builder;Lcom/microsoft/live/LiveOperation;)V

    return-object v0
.end method

.method public result(Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation$Builder;
    .locals 1
    .param p1, "result"    # Lorg/json/JSONObject;

    .prologue
    .line 51
    sget-boolean v0, Lcom/microsoft/live/LiveOperation$Builder;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 52
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveOperation$Builder;->result:Lorg/json/JSONObject;

    .line 53
    return-object p0
.end method

.method public userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation$Builder;
    .locals 0
    .param p1, "userState"    # Ljava/lang/Object;

    .prologue
    .line 57
    iput-object p1, p0, Lcom/microsoft/live/LiveOperation$Builder;->userState:Ljava/lang/Object;

    .line 58
    return-object p0
.end method
