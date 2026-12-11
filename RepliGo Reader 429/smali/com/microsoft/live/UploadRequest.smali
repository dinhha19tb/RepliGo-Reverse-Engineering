.class Lcom/microsoft/live/UploadRequest;
.super Lcom/microsoft/live/EntityEnclosingApiRequest;
.source "UploadRequest.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/microsoft/live/EntityEnclosingApiRequest",
        "<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final ERROR_KEY:Ljava/lang/String; = "error"

.field private static final FILE_PATH:Ljava/lang/String; = "file."

.field public static final METHOD:Ljava/lang/String; = "PUT"

.field private static final UPLOAD_LOCATION_KEY:Ljava/lang/String; = "upload_location"


# instance fields
.field private currentRequest:Lorg/apache/http/client/methods/HttpUriRequest;

.field private final filename:Ljava/lang/String;

.field private final isFileUpload:Z

.field private final overwrite:Lcom/microsoft/live/OverwriteOption;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 20
    const-class v0, Lcom/microsoft/live/UploadRequest;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/UploadRequest;->$assertionsDisabled:Z

    .line 26
    return-void

    .line 20
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;Ljava/lang/String;Lcom/microsoft/live/OverwriteOption;)V
    .locals 9
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;
    .param p2, "client"    # Lorg/apache/http/client/HttpClient;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "entity"    # Lorg/apache/http/HttpEntity;
    .param p5, "filename"    # Ljava/lang/String;
    .param p6, "overwrite"    # Lcom/microsoft/live/OverwriteOption;

    .prologue
    .line 45
    .line 47
    sget-object v3, Lcom/microsoft/live/JsonResponseHandler;->INSTANCE:Lcom/microsoft/live/JsonResponseHandler;

    .line 50
    sget-object v6, Lcom/microsoft/live/ApiRequest$ResponseCodes;->SUPPRESS:Lcom/microsoft/live/ApiRequest$ResponseCodes;

    .line 51
    sget-object v7, Lcom/microsoft/live/ApiRequest$Redirects;->UNSUPPRESSED:Lcom/microsoft/live/ApiRequest$Redirects;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v7}, Lcom/microsoft/live/EntityEnclosingApiRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Lorg/apache/http/client/ResponseHandler;Ljava/lang/String;Lorg/apache/http/HttpEntity;Lcom/microsoft/live/ApiRequest$ResponseCodes;Lcom/microsoft/live/ApiRequest$Redirects;)V

    .line 53
    sget-boolean v0, Lcom/microsoft/live/UploadRequest;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 55
    :cond_0
    iput-object p5, p0, Lcom/microsoft/live/UploadRequest;->filename:Ljava/lang/String;

    .line 56
    iput-object p6, p0, Lcom/microsoft/live/UploadRequest;->overwrite:Lcom/microsoft/live/OverwriteOption;

    .line 58
    iget-object v0, p0, Lcom/microsoft/live/UploadRequest;->pathUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 59
    .local v8, "lowerCasePath":Ljava/lang/String;
    const-string v0, "file."

    invoke-virtual {v8, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/microsoft/live/UploadRequest;->isFileUpload:Z

    .line 60
    return-void

    .line 59
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getUploadLocation()Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 134
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    iget-object v1, p0, Lcom/microsoft/live/UploadRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    invoke-virtual {v1}, Lcom/microsoft/live/UriBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/microsoft/live/UploadRequest;->currentRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    .line 135
    invoke-super {p0}, Lcom/microsoft/live/EntityEnclosingApiRequest;->execute()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method


# virtual methods
.method protected createHttpRequest()Lorg/apache/http/client/methods/HttpUriRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 124
    iget-object v0, p0, Lcom/microsoft/live/UploadRequest;->currentRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    return-object v0
.end method

.method public bridge synthetic execute()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/microsoft/live/UploadRequest;->execute()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public execute()Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 73
    iget-object v5, p0, Lcom/microsoft/live/UploadRequest;->pathUri:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->isRelative()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 74
    invoke-direct {p0}, Lcom/microsoft/live/UploadRequest;->getUploadLocation()Lorg/json/JSONObject;

    move-result-object v1

    .line 80
    .local v1, "response":Lorg/json/JSONObject;
    const-string v5, "error"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 119
    .end local v1    # "response":Lorg/json/JSONObject;
    :goto_0
    return-object v1

    .line 82
    .restart local v1    # "response":Lorg/json/JSONObject;
    :cond_0
    const-string v5, "upload_location"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 83
    new-instance v5, Lcom/microsoft/live/LiveOperationException;

    const-string v6, "The provided path does not contain an upload_location."

    invoke-direct {v5, v6}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 89
    :cond_1
    :try_start_0
    const-string v5, "upload_location"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 94
    .local v2, "uploadLocation":Ljava/lang/String;
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {v5}, Lcom/microsoft/live/UriBuilder;->newInstance(Landroid/net/Uri;)Lcom/microsoft/live/UriBuilder;

    move-result-object v4

    .line 101
    .local v4, "uploadRequestUri":Lcom/microsoft/live/UriBuilder;
    iget-object v5, p0, Lcom/microsoft/live/UploadRequest;->pathUri:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/microsoft/live/UriBuilder;->appendQueryString(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    .line 106
    .end local v1    # "response":Lorg/json/JSONObject;
    .end local v2    # "uploadLocation":Ljava/lang/String;
    :goto_1
    iget-boolean v5, p0, Lcom/microsoft/live/UploadRequest;->isFileUpload:Z

    if-nez v5, :cond_2

    .line 110
    iget-object v5, p0, Lcom/microsoft/live/UploadRequest;->filename:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/microsoft/live/UriBuilder;->appendToPath(Ljava/lang/String;)Lcom/microsoft/live/UriBuilder;

    .line 111
    iget-object v5, p0, Lcom/microsoft/live/UploadRequest;->overwrite:Lcom/microsoft/live/OverwriteOption;

    invoke-virtual {v5, v4}, Lcom/microsoft/live/OverwriteOption;->appendQueryParameterOnTo(Lcom/microsoft/live/UriBuilder;)V

    .line 114
    :cond_2
    new-instance v3, Lorg/apache/http/client/methods/HttpPut;

    invoke-virtual {v4}, Lcom/microsoft/live/UriBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lorg/apache/http/client/methods/HttpPut;-><init>(Ljava/lang/String;)V

    .line 115
    .local v3, "uploadRequest":Lorg/apache/http/client/methods/HttpPut;
    iget-object v5, p0, Lcom/microsoft/live/UploadRequest;->entity:Lorg/apache/http/HttpEntity;

    invoke-virtual {v3, v5}, Lorg/apache/http/client/methods/HttpPut;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 117
    iput-object v3, p0, Lcom/microsoft/live/UploadRequest;->currentRequest:Lorg/apache/http/client/methods/HttpUriRequest;

    .line 119
    invoke-super {p0}, Lcom/microsoft/live/EntityEnclosingApiRequest;->execute()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    move-object v1, v5

    goto :goto_0

    .line 90
    .end local v3    # "uploadRequest":Lorg/apache/http/client/methods/HttpPut;
    .end local v4    # "uploadRequestUri":Lcom/microsoft/live/UriBuilder;
    .restart local v1    # "response":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 91
    .local v0, "e":Lorg/json/JSONException;
    new-instance v5, Lcom/microsoft/live/LiveOperationException;

    const-string v6, "An error occured while communicating with the server during the operation. Please try again later."

    invoke-direct {v5, v6, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v5

    .line 103
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v1    # "response":Lorg/json/JSONObject;
    :cond_3
    iget-object v4, p0, Lcom/microsoft/live/UploadRequest;->requestUri:Lcom/microsoft/live/UriBuilder;

    .restart local v4    # "uploadRequestUri":Lcom/microsoft/live/UriBuilder;
    goto :goto_1
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .prologue
    .line 64
    const-string v0, "PUT"

    return-object v0
.end method
