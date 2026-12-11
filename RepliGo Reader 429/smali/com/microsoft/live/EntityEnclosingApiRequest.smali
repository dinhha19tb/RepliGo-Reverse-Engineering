.class abstract Lcom/microsoft/live/EntityEnclosingApiRequest;
.super Lcom/microsoft/live/ApiRequest;
.source "EntityEnclosingApiRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;,
        Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableOutputStream;,
        Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResponseType:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/microsoft/live/ApiRequest",
        "<TResponseType;>;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected final entity:Lorg/apache/http/HttpEntity;

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 24
    const-class v0, Lcom/microsoft/live/EntityEnclosingApiRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V
    .locals 8
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p4, "path"    # Ljava/lang/String;
    .param p5, "entity"    # Lorg/apache/http/HttpEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/LiveConnectSession;",
            "Lorg/apache/http/client/HttpClient;",
            "Lorg/apache/http/client/ResponseHandler",
            "<TResponseType;>;",
            "Ljava/lang/String;",
            "Lorg/apache/http/HttpEntity;",
            ")V"
        }
    .end annotation

    .prologue
    .line 129
    .line 134
    .local p0, "this":Lcom/microsoft/live/EntityEnclosingApiRequest;, "Lcom/microsoft/live/EntityEnclosingApiRequest<TResponseType;>;"
    .local p3, "responseHandler":Lorg/apache/http/client/ResponseHandler;, "Lorg/apache/http/client/ResponseHandler<TResponseType;>;"
    sget-object v6, Lcom/microsoft/live/ApiRequest$ResponseCodes;->SUPPRESS:Lcom/microsoft/live/ApiRequest$ResponseCodes;

    .line 135
    sget-object v7, Lcom/microsoft/live/ApiRequest$Redirects;->SUPPRESS:Lcom/microsoft/live/ApiRequest$Redirects;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v7}, Lcom/microsoft/live/EntityEnclosingApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lorg/apache/http/HttpEntity;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V

    .line 136
    return-void
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lorg/apache/http/HttpEntity;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V
    .locals 7
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p4, "path"    # Ljava/lang/String;
    .param p5, "entity"    # Lorg/apache/http/HttpEntity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/LiveConnectSession;",
            "Lorg/apache/http/client/HttpClient;",
            "Lorg/apache/http/client/ResponseHandler",
            "<TResponseType;>;",
            "Ljava/lang/String;",
            "Lorg/apache/http/HttpEntity;",
            "Lcom/microsoft/live/ApiRequest$ResponseCodes;",
            "Lcom/microsoft/live/ApiRequest$Redirects;",
            ")V"
        }
    .end annotation

    .prologue
    .line 153
    .local p0, "this":Lcom/microsoft/live/EntityEnclosingApiRequest;, "Lcom/microsoft/live/EntityEnclosingApiRequest<TResponseType;>;"
    .local p3, "responseHandler":Lorg/apache/http/client/ResponseHandler;, "Lorg/apache/http/client/ResponseHandler<TResponseType;>;"
    .local p6, "responseCodes":Lcom/microsoft/live/ApiRequest$ResponseCodes;, "Lcom/microsoft/live/ApiRequest$ResponseCodes;"
    .local p7, "redirects":Lcom/microsoft/live/ApiRequest$Redirects;, "Lcom/microsoft/live/ApiRequest$Redirects;"
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/microsoft/live/ApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V

    .line 155
    sget-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p5, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 157
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest;->listeners:Ljava/util/List;

    .line 158
    new-instance v0, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;

    iget-object v1, p0, Lcom/microsoft/live/EntityEnclosingApiRequest;->listeners:Ljava/util/List;

    invoke-direct {v0, p5, v1}, Lcom/microsoft/live/EntityEnclosingApiRequest$ProgressableEntity;-><init>(Lorg/apache/http/HttpEntity;Ljava/util/List;)V

    iput-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest;->entity:Lorg/apache/http/HttpEntity;

    .line 159
    return-void
.end method


# virtual methods
.method public addListener(Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;)Z
    .locals 1

    .prologue
    .line 168
    .local p0, "this":Lcom/microsoft/live/EntityEnclosingApiRequest;, "Lcom/microsoft/live/EntityEnclosingApiRequest<TResponseType;>;"
    .local p1, "listener":Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;, "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;"
    sget-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public removeListener(Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;)Z
    .locals 1

    .prologue
    .line 180
    .local p0, "this":Lcom/microsoft/live/EntityEnclosingApiRequest;, "Lcom/microsoft/live/EntityEnclosingApiRequest<TResponseType;>;"
    .local p1, "listener":Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;, "Lcom/microsoft/live/EntityEnclosingApiRequest$UploadProgressListener;"
    sget-boolean v0, Lcom/microsoft/live/EntityEnclosingApiRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/microsoft/live/EntityEnclosingApiRequest;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
