.class Lcom/microsoft/live/TokenRequestAsync;
.super Landroid/os/AsyncTask;
.source "TokenRequestAsync.java"

# interfaces
.implements Lcom/microsoft/live/ObservableOAuthRequest;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;",
        "Lcom/microsoft/live/ObservableOAuthRequest;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private exception:Lcom/microsoft/live/LiveAuthException;

.field private final observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

.field private final request:Lcom/microsoft/live/TokenRequest;

.field private response:Lcom/microsoft/live/OAuthResponse;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const-class v0, Lcom/microsoft/live/TokenRequestAsync;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/TokenRequestAsync;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/TokenRequest;)V
    .locals 1
    .param p1, "request"    # Lcom/microsoft/live/TokenRequest;

    .prologue
    .line 32
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 33
    sget-boolean v0, Lcom/microsoft/live/TokenRequestAsync;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 35
    :cond_0
    new-instance v0, Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-direct {v0}, Lcom/microsoft/live/DefaultObservableOAuthRequest;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/TokenRequestAsync;->observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    .line 36
    iput-object p1, p0, Lcom/microsoft/live/TokenRequestAsync;->request:Lcom/microsoft/live/TokenRequest;

    .line 37
    return-void
.end method


# virtual methods
.method public addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V
    .locals 1
    .param p1, "observer"    # Lcom/microsoft/live/OAuthRequestObserver;

    .prologue
    .line 41
    iget-object v0, p0, Lcom/microsoft/live/TokenRequestAsync;->observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V

    .line 42
    return-void
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/TokenRequestAsync;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 52
    :try_start_0
    iget-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->request:Lcom/microsoft/live/TokenRequest;

    invoke-virtual {v1}, Lcom/microsoft/live/TokenRequest;->execute()Lcom/microsoft/live/OAuthResponse;

    move-result-object v1

    iput-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->response:Lcom/microsoft/live/OAuthResponse;
    :try_end_0
    .catch Lcom/microsoft/live/LiveAuthException; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    :goto_0
    const/4 v1, 0x0

    return-object v1

    .line 53
    :catch_0
    move-exception v0

    .line 54
    .local v0, "e":Lcom/microsoft/live/LiveAuthException;
    iput-object v0, p0, Lcom/microsoft/live/TokenRequestAsync;->exception:Lcom/microsoft/live/LiveAuthException;

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/microsoft/live/TokenRequestAsync;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 62
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 64
    iget-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->response:Lcom/microsoft/live/OAuthResponse;

    if-eqz v1, :cond_0

    .line 65
    iget-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    iget-object v2, p0, Lcom/microsoft/live/TokenRequestAsync;->response:Lcom/microsoft/live/OAuthResponse;

    invoke-virtual {v1, v2}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->notifyObservers(Lcom/microsoft/live/OAuthResponse;)V

    .line 72
    :goto_0
    return-void

    .line 66
    :cond_0
    iget-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->exception:Lcom/microsoft/live/LiveAuthException;

    if-eqz v1, :cond_1

    .line 67
    iget-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    iget-object v2, p0, Lcom/microsoft/live/TokenRequestAsync;->exception:Lcom/microsoft/live/LiveAuthException;

    invoke-virtual {v1, v2}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->notifyObservers(Lcom/microsoft/live/LiveAuthException;)V

    goto :goto_0

    .line 69
    :cond_1
    new-instance v0, Lcom/microsoft/live/LiveAuthException;

    const-string v1, "An error occured on the client during the operation."

    invoke-direct {v0, v1}, Lcom/microsoft/live/LiveAuthException;-><init>(Ljava/lang/String;)V

    .line 70
    .local v0, "exception":Lcom/microsoft/live/LiveAuthException;
    iget-object v1, p0, Lcom/microsoft/live/TokenRequestAsync;->observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v1, v0}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->notifyObservers(Lcom/microsoft/live/LiveAuthException;)V

    goto :goto_0
.end method

.method public removeObserver(Lcom/microsoft/live/OAuthRequestObserver;)Z
    .locals 1
    .param p1, "observer"    # Lcom/microsoft/live/OAuthRequestObserver;

    .prologue
    .line 46
    iget-object v0, p0, Lcom/microsoft/live/TokenRequestAsync;->observerable:Lcom/microsoft/live/DefaultObservableOAuthRequest;

    invoke-virtual {v0, p1}, Lcom/microsoft/live/DefaultObservableOAuthRequest;->removeObserver(Lcom/microsoft/live/OAuthRequestObserver;)Z

    move-result v0

    return v0
.end method
