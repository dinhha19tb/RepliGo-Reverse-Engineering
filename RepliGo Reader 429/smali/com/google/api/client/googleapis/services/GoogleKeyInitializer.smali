.class public Lcom/google/api/client/googleapis/services/GoogleKeyInitializer;
.super Ljava/lang/Object;
.source "GoogleKeyInitializer.java"

# interfaces
.implements Lcom/google/api/client/http/json/JsonHttpRequestInitializer;
.implements Lcom/google/api/client/googleapis/services/GoogleClientRequestInitializer;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final key:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/google/api/client/googleapis/services/GoogleKeyInitializer;->key:Ljava/lang/String;

    .line 55
    return-void
.end method


# virtual methods
.method public initialize(Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 62
    .local p1, "request":Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest;, "Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest<*>;"
    const-string v0, "key"

    iget-object v1, p0, Lcom/google/api/client/googleapis/services/GoogleKeyInitializer;->key:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    return-void
.end method

.method public initialize(Lcom/google/api/client/http/json/JsonHttpRequest;)V
    .locals 2
    .param p1, "request"    # Lcom/google/api/client/http/json/JsonHttpRequest;

    .prologue
    .line 58
    const-string v0, "key"

    iget-object v1, p0, Lcom/google/api/client/googleapis/services/GoogleKeyInitializer;->key:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/google/api/client/http/json/JsonHttpRequest;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    return-void
.end method
