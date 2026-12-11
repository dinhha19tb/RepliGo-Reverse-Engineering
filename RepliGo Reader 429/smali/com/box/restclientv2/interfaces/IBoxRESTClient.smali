.class public interface abstract Lcom/box/restclientv2/interfaces/IBoxRESTClient;
.super Ljava/lang/Object;
.source "IBoxRESTClient.java"


# virtual methods
.method public abstract execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation
.end method
