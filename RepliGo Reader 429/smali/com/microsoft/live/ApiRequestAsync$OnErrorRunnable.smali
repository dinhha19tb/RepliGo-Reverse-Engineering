.class Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;
.super Ljava/lang/Object;
.source "ApiRequestAsync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/microsoft/live/ApiRequestAsync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnErrorRunnable"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final exception:Lcom/microsoft/live/LiveOperationException;

.field final synthetic this$0:Lcom/microsoft/live/ApiRequestAsync;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 51
    const-class v0, Lcom/microsoft/live/ApiRequestAsync;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/ApiRequestAsync;Lcom/microsoft/live/LiveOperationException;)V
    .locals 1
    .param p2, "exception"    # Lcom/microsoft/live/LiveOperationException;

    .prologue
    .line 55
    iput-object p1, p0, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;->this$0:Lcom/microsoft/live/ApiRequestAsync;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    sget-boolean v0, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 58
    :cond_0
    iput-object p2, p0, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;->exception:Lcom/microsoft/live/LiveOperationException;

    .line 59
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 63
    iget-object v1, p0, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;->this$0:Lcom/microsoft/live/ApiRequestAsync;

    invoke-static {v1}, Lcom/microsoft/live/ApiRequestAsync;->access$3(Lcom/microsoft/live/ApiRequestAsync;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 66
    return-void

    .line 63
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/ApiRequestAsync$Observer;

    .line 64
    .local v0, "observer":Lcom/microsoft/live/ApiRequestAsync$Observer;, "Lcom/microsoft/live/ApiRequestAsync$Observer<TResponseType;>;"
    iget-object v2, p0, Lcom/microsoft/live/ApiRequestAsync$OnErrorRunnable;->exception:Lcom/microsoft/live/LiveOperationException;

    invoke-interface {v0, v2}, Lcom/microsoft/live/ApiRequestAsync$Observer;->onError(Lcom/microsoft/live/LiveOperationException;)V

    goto :goto_0
.end method
