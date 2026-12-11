.class Lcom/microsoft/live/DefaultObservableOAuthRequest;
.super Ljava/lang/Object;
.source "DefaultObservableOAuthRequest.java"

# interfaces
.implements Lcom/microsoft/live/ObservableOAuthRequest;


# instance fields
.field private final observers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/microsoft/live/OAuthRequestObserver;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/DefaultObservableOAuthRequest;->observers:Ljava/util/List;

    .line 22
    return-void
.end method


# virtual methods
.method public addObserver(Lcom/microsoft/live/OAuthRequestObserver;)V
    .locals 1
    .param p1, "observer"    # Lcom/microsoft/live/OAuthRequestObserver;

    .prologue
    .line 26
    iget-object v0, p0, Lcom/microsoft/live/DefaultObservableOAuthRequest;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    return-void
.end method

.method public notifyObservers(Lcom/microsoft/live/LiveAuthException;)V
    .locals 3
    .param p1, "exception"    # Lcom/microsoft/live/LiveAuthException;

    .prologue
    .line 35
    iget-object v1, p0, Lcom/microsoft/live/DefaultObservableOAuthRequest;->observers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 38
    return-void

    .line 35
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/OAuthRequestObserver;

    .line 36
    .local v0, "observer":Lcom/microsoft/live/OAuthRequestObserver;
    invoke-interface {v0, p1}, Lcom/microsoft/live/OAuthRequestObserver;->onException(Lcom/microsoft/live/LiveAuthException;)V

    goto :goto_0
.end method

.method public notifyObservers(Lcom/microsoft/live/OAuthResponse;)V
    .locals 3
    .param p1, "response"    # Lcom/microsoft/live/OAuthResponse;

    .prologue
    .line 46
    iget-object v1, p0, Lcom/microsoft/live/DefaultObservableOAuthRequest;->observers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 49
    return-void

    .line 46
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/microsoft/live/OAuthRequestObserver;

    .line 47
    .local v0, "observer":Lcom/microsoft/live/OAuthRequestObserver;
    invoke-interface {v0, p1}, Lcom/microsoft/live/OAuthRequestObserver;->onResponse(Lcom/microsoft/live/OAuthResponse;)V

    goto :goto_0
.end method

.method public removeObserver(Lcom/microsoft/live/OAuthRequestObserver;)Z
    .locals 1
    .param p1, "observer"    # Lcom/microsoft/live/OAuthRequestObserver;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/microsoft/live/DefaultObservableOAuthRequest;->observers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
