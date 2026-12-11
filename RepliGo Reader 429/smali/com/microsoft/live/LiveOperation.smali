.class public Lcom/microsoft/live/LiveOperation;
.super Ljava/lang/Object;
.source "LiveOperation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/LiveOperation$Builder;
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
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final method:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private result:Lorg/json/JSONObject;

.field private final userState:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 17
    const-class v0, Lcom/microsoft/live/LiveOperation;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveOperation;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private constructor <init>(Lcom/microsoft/live/LiveOperation$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/microsoft/live/LiveOperation$Builder;

    .prologue
    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-static {p1}, Lcom/microsoft/live/LiveOperation$Builder;->access$0(Lcom/microsoft/live/LiveOperation$Builder;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveOperation;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    .line 70
    invoke-static {p1}, Lcom/microsoft/live/LiveOperation$Builder;->access$1(Lcom/microsoft/live/LiveOperation$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveOperation;->method:Ljava/lang/String;

    .line 71
    invoke-static {p1}, Lcom/microsoft/live/LiveOperation$Builder;->access$2(Lcom/microsoft/live/LiveOperation$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveOperation;->path:Ljava/lang/String;

    .line 72
    invoke-static {p1}, Lcom/microsoft/live/LiveOperation$Builder;->access$3(Lcom/microsoft/live/LiveOperation$Builder;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveOperation;->result:Lorg/json/JSONObject;

    .line 73
    invoke-static {p1}, Lcom/microsoft/live/LiveOperation$Builder;->access$4(Lcom/microsoft/live/LiveOperation$Builder;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/microsoft/live/LiveOperation;->userState:Ljava/lang/Object;

    .line 74
    return-void
.end method

.method synthetic constructor <init>(Lcom/microsoft/live/LiveOperation$Builder;Lcom/microsoft/live/LiveOperation;)V
    .locals 0

    .prologue
    .line 68
    invoke-direct {p0, p1}, Lcom/microsoft/live/LiveOperation;-><init>(Lcom/microsoft/live/LiveOperation$Builder;)V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 78
    iget-object v2, p0, Lcom/microsoft/live/LiveOperation;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    if-eqz v2, :cond_1

    move v0, v1

    .line 79
    .local v0, "isCancelable":Z
    :goto_0
    if-eqz v0, :cond_0

    .line 80
    iget-object v2, p0, Lcom/microsoft/live/LiveOperation;->apiRequestAsync:Lcom/microsoft/live/ApiRequestAsync;

    invoke-virtual {v2, v1}, Lcom/microsoft/live/ApiRequestAsync;->cancel(Z)Z

    .line 82
    :cond_0
    return-void

    .line 78
    .end local v0    # "isCancelable":Z
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation;->method:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getRawResult()Ljava/lang/String;
    .locals 2

    .prologue
    .line 102
    invoke-virtual {p0}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v0

    .line 103
    .local v0, "result":Lorg/json/JSONObject;
    if-nez v0, :cond_0

    .line 104
    const/4 v1, 0x0

    .line 107
    :goto_0
    return-object v1

    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public getResult()Lorg/json/JSONObject;
    .locals 1

    .prologue
    .line 114
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation;->result:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getUserState()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lcom/microsoft/live/LiveOperation;->userState:Ljava/lang/Object;

    return-object v0
.end method

.method setResult(Lorg/json/JSONObject;)V
    .locals 1
    .param p1, "result"    # Lorg/json/JSONObject;

    .prologue
    .line 125
    sget-boolean v0, Lcom/microsoft/live/LiveOperation;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 127
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveOperation;->result:Lorg/json/JSONObject;

    .line 128
    return-void
.end method
