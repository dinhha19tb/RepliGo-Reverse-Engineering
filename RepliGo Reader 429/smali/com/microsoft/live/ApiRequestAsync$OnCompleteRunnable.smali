.class Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;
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
    name = "OnCompleteRunnable"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final response:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TResponseType;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/microsoft/live/ApiRequestAsync;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 33
    const-class v0, Lcom/microsoft/live/ApiRequestAsync;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/ApiRequestAsync;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResponseType;)V"
        }
    .end annotation

    .prologue
    .line 37
    .local p2, "response":Ljava/lang/Object;, "TResponseType;"
    iput-object p1, p0, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;->this$0:Lcom/microsoft/live/ApiRequestAsync;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    sget-boolean v0, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 40
    :cond_0
    iput-object p2, p0, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;->response:Ljava/lang/Object;

    .line 41
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 45
    iget-object v1, p0, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;->this$0:Lcom/microsoft/live/ApiRequestAsync;

    invoke-static {v1}, Lcom/microsoft/live/ApiRequestAsync;->access$3(Lcom/microsoft/live/ApiRequestAsync;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 48
    return-void

    .line 45
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/ApiRequestAsync$Observer;

    .line 46
    .local v0, "observer":Lcom/microsoft/live/ApiRequestAsync$Observer;, "Lcom/microsoft/live/ApiRequestAsync$Observer<TResponseType;>;"
    iget-object v2, p0, Lcom/microsoft/live/ApiRequestAsync$OnCompleteRunnable;->response:Ljava/lang/Object;

    invoke-interface {v0, v2}, Lcom/microsoft/live/ApiRequestAsync$Observer;->onComplete(Ljava/lang/Object;)V

    goto :goto_0
.end method
