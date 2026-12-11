.class public Lcom/microsoft/live/LiveConnectClient;
.super Ljava/lang/Object;
.source "LiveConnectClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;,
        Lcom/microsoft/live/LiveConnectClient$DownloadObserver;,
        Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;,
        Lcom/microsoft/live/LiveConnectClient$OperationObserver;,
        Lcom/microsoft/live/LiveConnectClient$ParamNames;,
        Lcom/microsoft/live/LiveConnectClient$SessionState;,
        Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static BUFFER_SIZE:I = 0x0

.field private static CONNECT_TIMEOUT_IN_MS:I = 0x0

.field private static final DESTINATION_KEY:Ljava/lang/String; = "destination"

.field private static volatile HTTP_CLIENT:Lorg/apache/http/client/HttpClient;

.field private static HTTP_CLIENT_LOCK:Ljava/lang/Object;

.field private static final NULL_DOWNLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveDownloadOperationListener;

.field private static final NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

.field private static final NULL_UPLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveUploadOperationListener;

.field private static SOCKET_TIMEOUT_IN_MS:I


# instance fields
.field private httpClient:Lorg/apache/http/client/HttpClient;

.field private final session:Lcom/microsoft/live/LiveConnectSession;

.field private sessionState:Lcom/microsoft/live/LiveConnectClient$SessionState;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/16 v1, 0x7530

    .line 65
    const-class v0, Lcom/microsoft/live/LiveConnectClient;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    .line 336
    const/16 v0, 0x400

    sput v0, Lcom/microsoft/live/LiveConnectClient;->BUFFER_SIZE:I

    .line 337
    sput v1, Lcom/microsoft/live/LiveConnectClient;->CONNECT_TIMEOUT_IN_MS:I

    .line 343
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/microsoft/live/LiveConnectClient;->HTTP_CLIENT_LOCK:Ljava/lang/Object;

    .line 366
    sput v1, Lcom/microsoft/live/LiveConnectClient;->SOCKET_TIMEOUT_IN_MS:I

    .line 369
    new-instance v0, Lcom/microsoft/live/LiveConnectClient$1;

    invoke-direct {v0}, Lcom/microsoft/live/LiveConnectClient$1;-><init>()V

    sput-object v0, Lcom/microsoft/live/LiveConnectClient;->NULL_DOWNLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveDownloadOperationListener;

    .line 393
    new-instance v0, Lcom/microsoft/live/LiveConnectClient$2;

    invoke-direct {v0}, Lcom/microsoft/live/LiveConnectClient$2;-><init>()V

    sput-object v0, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 406
    new-instance v0, Lcom/microsoft/live/LiveConnectClient$3;

    invoke-direct {v0}, Lcom/microsoft/live/LiveConnectClient$3;-><init>()V

    sput-object v0, Lcom/microsoft/live/LiveConnectClient;->NULL_UPLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveUploadOperationListener;

    .line 429
    return-void

    .line 65
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Lcom/microsoft/live/LiveConnectSession;)V
    .locals 4
    .param p1, "session"    # Lcom/microsoft/live/LiveConnectSession;

    .prologue
    .line 617
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 618
    const-string v1, "session"

    invoke-static {p1, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 620
    invoke-virtual {p1}, Lcom/microsoft/live/LiveConnectSession;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    .line 621
    .local v0, "accessToken":Ljava/lang/String;
    const-string v1, "session.getAccessToken()"

    invoke-static {v0, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    .line 624
    sget-object v1, Lcom/microsoft/live/LiveConnectClient$SessionState;->LOGGED_IN:Lcom/microsoft/live/LiveConnectClient$SessionState;

    iput-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->sessionState:Lcom/microsoft/live/LiveConnectClient$SessionState;

    .line 628
    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    const-string v2, "accessToken"

    new-instance v3, Lcom/microsoft/live/LiveConnectClient$4;

    invoke-direct {v3, p0}, Lcom/microsoft/live/LiveConnectClient$4;-><init>(Lcom/microsoft/live/LiveConnectClient;)V

    invoke-virtual {v1, v2, v3}, Lcom/microsoft/live/LiveConnectSession;->addPropertyChangeListener(Ljava/lang/String;Ljava/beans/PropertyChangeListener;)V

    .line 641
    invoke-static {}, Lcom/microsoft/live/LiveConnectClient;->getHttpClient()Lorg/apache/http/client/HttpClient;

    move-result-object v1

    iput-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 642
    return-void
.end method

.method static synthetic access$0()I
    .locals 1

    .prologue
    .line 336
    sget v0, Lcom/microsoft/live/LiveConnectClient;->BUFFER_SIZE:I

    return v0
.end method

.method static synthetic access$1(Ljava/io/Closeable;)V
    .locals 0

    .prologue
    .line 461
    invoke-static {p0}, Lcom/microsoft/live/LiveConnectClient;->closeSilently(Ljava/io/Closeable;)V

    return-void
.end method

.method static synthetic access$2(Lcom/microsoft/live/LiveConnectClient;Lcom/microsoft/live/LiveConnectClient$SessionState;)V
    .locals 0

    .prologue
    .line 608
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient;->sessionState:Lcom/microsoft/live/LiveConnectClient$SessionState;

    return-void
.end method

.method private static assertIsUri(Ljava/lang/String;)Ljava/net/URI;
    .locals 6
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 439
    :try_start_0
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 440
    :catch_0
    move-exception v0

    .line 441
    .local v0, "e":Ljava/net/URISyntaxException;
    const-string v2, "Input parameter \'%1$s\' is invalid. \'%1$s\' must be a valid URI."

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "path"

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 442
    .local v1, "message":Ljava/lang/String;
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static assertValidPath(Ljava/lang/String;)V
    .locals 1
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 457
    const-string v0, "path"

    invoke-static {p0, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    invoke-static {p0}, Lcom/microsoft/live/LiveConnectClient;->assertIsUri(Ljava/lang/String;)Ljava/net/URI;

    .line 459
    return-void
.end method

.method private static assertValidRelativePath(Ljava/lang/String;)V
    .locals 5
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 481
    const-string v1, "path"

    invoke-static {p0, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 484
    :cond_0
    const-string v1, "Input parameter \'%1$s\' is invalid. \'%1$s\' cannot be absolute."

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "path"

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 485
    .local v0, "message":Ljava/lang/String;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 487
    .end local v0    # "message":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method private static closeSilently(Ljava/io/Closeable;)V
    .locals 1
    .param p0, "c"    # Ljava/io/Closeable;

    .prologue
    .line 463
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 467
    :goto_0
    return-void

    .line 464
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private createCopyRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/CopyRequest;
    .locals 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1765
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1766
    :cond_0
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v2, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1768
    :cond_1
    const-string v2, "destination"

    invoke-static {v2, p2}, Lcom/microsoft/live/LiveConnectClient;->createJsonBody(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1769
    .local v0, "body":Lorg/json/JSONObject;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->createJsonEntity(Lorg/json/JSONObject;)Lcom/microsoft/live/JsonEntity;

    move-result-object v1

    .line 1770
    .local v1, "entity":Lorg/apache/http/HttpEntity;
    new-instance v2, Lcom/microsoft/live/CopyRequest;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v4, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v2, v3, v4, p1, v1}, Lcom/microsoft/live/CopyRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V

    return-object v2
.end method

.method private static createJsonBody(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    .line 496
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 497
    .local v0, "tempBody":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    return-object v1
.end method

.method private createJsonEntity(Lorg/json/JSONObject;)Lcom/microsoft/live/JsonEntity;
    .locals 3
    .param p1, "body"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1774
    sget-boolean v1, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    if-nez p1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 1777
    :cond_0
    :try_start_0
    new-instance v1, Lcom/microsoft/live/JsonEntity;

    invoke-direct {v1, p1}, Lcom/microsoft/live/JsonEntity;-><init>(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 1778
    :catch_0
    move-exception v0

    .line 1779
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v1, Lcom/microsoft/live/LiveOperationException;

    const-string v2, "An error occured on the client during the operation."

    invoke-direct {v1, v2, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private createMoveRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/MoveRequest;
    .locals 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1785
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v2, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1786
    :cond_0
    sget-boolean v2, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v2, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 1788
    :cond_1
    const-string v2, "destination"

    invoke-static {v2, p2}, Lcom/microsoft/live/LiveConnectClient;->createJsonBody(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1789
    .local v0, "body":Lorg/json/JSONObject;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->createJsonEntity(Lorg/json/JSONObject;)Lcom/microsoft/live/JsonEntity;

    move-result-object v1

    .line 1790
    .local v1, "entity":Lorg/apache/http/HttpEntity;
    new-instance v2, Lcom/microsoft/live/MoveRequest;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v4, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v2, v3, v4, p1, v1}, Lcom/microsoft/live/MoveRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V

    return-object v2
.end method

.method private createPostRequest(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/PostRequest;
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1795
    sget-boolean v1, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 1796
    :cond_0
    sget-boolean v1, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    if-nez p2, :cond_1

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 1798
    :cond_1
    invoke-direct {p0, p2}, Lcom/microsoft/live/LiveConnectClient;->createJsonEntity(Lorg/json/JSONObject;)Lcom/microsoft/live/JsonEntity;

    move-result-object v0

    .line 1799
    .local v0, "entity":Lorg/apache/http/HttpEntity;
    new-instance v1, Lcom/microsoft/live/PostRequest;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v1, v2, v3, p1, v0}, Lcom/microsoft/live/PostRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V

    return-object v1
.end method

.method private createPutRequest(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/PutRequest;
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1804
    sget-boolean v1, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v1, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 1805
    :cond_0
    sget-boolean v1, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v1, :cond_1

    if-nez p2, :cond_1

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 1807
    :cond_1
    invoke-direct {p0, p2}, Lcom/microsoft/live/LiveConnectClient;->createJsonEntity(Lorg/json/JSONObject;)Lcom/microsoft/live/JsonEntity;

    move-result-object v0

    .line 1808
    .local v0, "entity":Lorg/apache/http/HttpEntity;
    new-instance v1, Lcom/microsoft/live/PutRequest;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v1, v2, v3, p1, v0}, Lcom/microsoft/live/PutRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;)V

    return-object v1
.end method

.method private createUploadRequest(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;JLcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/UploadRequest;
    .locals 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "is"    # Ljava/io/InputStream;
    .param p4, "length"    # J
    .param p6, "overwrite"    # Lcom/microsoft/live/OverwriteOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1816
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 1817
    :cond_0
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 1818
    :cond_1
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_2

    if-nez p3, :cond_2

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 1820
    :cond_2
    new-instance v4, Lorg/apache/http/entity/InputStreamEntity;

    invoke-direct {v4, p3, p4, p5}, Lorg/apache/http/entity/InputStreamEntity;-><init>(Ljava/io/InputStream;J)V

    .line 1822
    .local v4, "entity":Lorg/apache/http/entity/InputStreamEntity;
    new-instance v0, Lcom/microsoft/live/UploadRequest;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    move-object v3, p1

    move-object v5, p2

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/microsoft/live/UploadRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;Lorg/apache/http/HttpEntity;Ljava/lang/String;Lcom/microsoft/live/OverwriteOption;)V

    return-object v0
.end method

.method private execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequest",
            "<",
            "Lorg/json/JSONObject;",
            ">;)",
            "Lcom/microsoft/live/LiveOperation;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1834
    .local p1, "request":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<Lorg/json/JSONObject;>;"
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->sessionState:Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-virtual {v2}, Lcom/microsoft/live/LiveConnectClient$SessionState;->check()V

    .line 1836
    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->execute()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 1839
    .local v1, "result":Lorg/json/JSONObject;
    new-instance v2, Lcom/microsoft/live/LiveOperation$Builder;

    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/microsoft/live/LiveOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lcom/microsoft/live/LiveOperation$Builder;->result(Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v0

    .line 1841
    .local v0, "builder":Lcom/microsoft/live/LiveOperation$Builder;
    invoke-virtual {v0}, Lcom/microsoft/live/LiveOperation$Builder;->build()Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    return-object v2
.end method

.method private executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 5
    .param p2, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;
    .param p3, "userState"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequest",
            "<",
            "Ljava/io/InputStream;",
            ">;",
            "Lcom/microsoft/live/LiveDownloadOperationListener;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/microsoft/live/LiveDownloadOperation;"
        }
    .end annotation

    .prologue
    .line 1855
    .local p1, "request":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<Ljava/io/InputStream;>;"
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->sessionState:Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-virtual {v2}, Lcom/microsoft/live/LiveConnectClient$SessionState;->check()V

    .line 1857
    invoke-static {p1}, Lcom/microsoft/live/ApiRequestAsync;->newInstance(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v0

    .line 1860
    .local v0, "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Ljava/io/InputStream;>;"
    new-instance v2, Lcom/microsoft/live/LiveDownloadOperation$Builder;

    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/microsoft/live/LiveDownloadOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1861
    invoke-virtual {v2, p3}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation$Builder;

    move-result-object v2

    .line 1862
    invoke-virtual {v2, v0}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveDownloadOperation$Builder;

    move-result-object v2

    .line 1863
    invoke-virtual {v2}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->build()Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v1

    .line 1866
    .local v1, "operation":Lcom/microsoft/live/LiveDownloadOperation;
    new-instance v2, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;

    invoke-direct {v2, v1}, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;-><init>(Lcom/microsoft/live/LiveDownloadOperation;)V

    invoke-virtual {p1, v2}, Lcom/microsoft/live/ApiRequest;->addObserver(Lcom/microsoft/live/ApiRequest$Observer;)V

    .line 1867
    new-instance v2, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;

    invoke-direct {v2, v1, p2}, Lcom/microsoft/live/LiveConnectClient$DownloadObserver;-><init>(Lcom/microsoft/live/LiveDownloadOperation;Lcom/microsoft/live/LiveDownloadOperationListener;)V

    invoke-virtual {v0, v2}, Lcom/microsoft/live/ApiRequestAsync;->addObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z

    .line 1868
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v2}, Lcom/microsoft/live/ApiRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1870
    return-object v1
.end method

.method private executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 5
    .param p2, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p3, "userState"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/microsoft/live/ApiRequest",
            "<",
            "Lorg/json/JSONObject;",
            ">;",
            "Lcom/microsoft/live/LiveOperationListener;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/microsoft/live/LiveOperation;"
        }
    .end annotation

    .prologue
    .line 1884
    .local p1, "request":Lcom/microsoft/live/ApiRequest;, "Lcom/microsoft/live/ApiRequest<Lorg/json/JSONObject;>;"
    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->sessionState:Lcom/microsoft/live/LiveConnectClient$SessionState;

    invoke-virtual {v2}, Lcom/microsoft/live/LiveConnectClient$SessionState;->check()V

    .line 1886
    invoke-static {p1}, Lcom/microsoft/live/ApiRequestAsync;->newInstance(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v0

    .line 1888
    .local v0, "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Lorg/json/JSONObject;>;"
    new-instance v2, Lcom/microsoft/live/LiveOperation$Builder;

    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/microsoft/live/ApiRequest;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/microsoft/live/LiveOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1889
    invoke-virtual {v2, p3}, Lcom/microsoft/live/LiveOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v2

    .line 1890
    invoke-virtual {v2, v0}, Lcom/microsoft/live/LiveOperation$Builder;->apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v2

    .line 1891
    invoke-virtual {v2}, Lcom/microsoft/live/LiveOperation$Builder;->build()Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    .line 1893
    .local v1, "operation":Lcom/microsoft/live/LiveOperation;
    new-instance v2, Lcom/microsoft/live/LiveConnectClient$OperationObserver;

    invoke-direct {v2, v1, p2}, Lcom/microsoft/live/LiveConnectClient$OperationObserver;-><init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveOperationListener;)V

    invoke-virtual {v0, v2}, Lcom/microsoft/live/ApiRequestAsync;->addObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z

    .line 1894
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v2}, Lcom/microsoft/live/ApiRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1896
    return-object v1
.end method

.method private static getHttpClient()Lorg/apache/http/client/HttpClient;
    .locals 8

    .prologue
    .line 503
    sget-object v3, Lcom/microsoft/live/LiveConnectClient;->HTTP_CLIENT:Lorg/apache/http/client/HttpClient;

    if-nez v3, :cond_1

    .line 504
    sget-object v4, Lcom/microsoft/live/LiveConnectClient;->HTTP_CLIENT_LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 505
    :try_start_0
    sget-object v3, Lcom/microsoft/live/LiveConnectClient;->HTTP_CLIENT:Lorg/apache/http/client/HttpClient;

    if-nez v3, :cond_0

    .line 506
    new-instance v1, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v1}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 507
    .local v1, "params":Lorg/apache/http/params/HttpParams;
    sget v3, Lcom/microsoft/live/LiveConnectClient;->CONNECT_TIMEOUT_IN_MS:I

    invoke-static {v1, v3}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 508
    sget v3, Lcom/microsoft/live/LiveConnectClient;->SOCKET_TIMEOUT_IN_MS:I

    invoke-static {v1, v3}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 510
    const/16 v3, 0x64

    invoke-static {v1, v3}, Lorg/apache/http/conn/params/ConnManagerParams;->setMaxTotalConnections(Lorg/apache/http/params/HttpParams;I)V

    .line 511
    sget-object v3, Lorg/apache/http/HttpVersion;->HTTP_1_1:Lorg/apache/http/HttpVersion;

    invoke-static {v1, v3}, Lorg/apache/http/params/HttpProtocolParams;->setVersion(Lorg/apache/http/params/HttpParams;Lorg/apache/http/ProtocolVersion;)V

    .line 513
    new-instance v2, Lorg/apache/http/conn/scheme/SchemeRegistry;

    invoke-direct {v2}, Lorg/apache/http/conn/scheme/SchemeRegistry;-><init>()V

    .line 514
    .local v2, "schemeRegistry":Lorg/apache/http/conn/scheme/SchemeRegistry;
    new-instance v3, Lorg/apache/http/conn/scheme/Scheme;

    const-string v5, "http"

    .line 515
    invoke-static {}, Lorg/apache/http/conn/scheme/PlainSocketFactory;->getSocketFactory()Lorg/apache/http/conn/scheme/PlainSocketFactory;

    move-result-object v6

    .line 516
    const/16 v7, 0x50

    invoke-direct {v3, v5, v6, v7}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    .line 514
    invoke-virtual {v2, v3}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    .line 517
    new-instance v3, Lorg/apache/http/conn/scheme/Scheme;

    const-string v5, "https"

    .line 518
    invoke-static {}, Lorg/apache/http/conn/ssl/SSLSocketFactory;->getSocketFactory()Lorg/apache/http/conn/ssl/SSLSocketFactory;

    move-result-object v6

    .line 519
    const/16 v7, 0x1bb

    invoke-direct {v3, v5, v6, v7}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    .line 517
    invoke-virtual {v2, v3}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    .line 525
    new-instance v0, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;

    invoke-direct {v0, v1, v2}, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;-><init>(Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    .line 526
    .local v0, "cm":Lorg/apache/http/conn/ClientConnectionManager;
    new-instance v3, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v3, v0, v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/conn/ClientConnectionManager;Lorg/apache/http/params/HttpParams;)V

    sput-object v3, Lcom/microsoft/live/LiveConnectClient;->HTTP_CLIENT:Lorg/apache/http/client/HttpClient;

    .line 504
    :cond_0
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 531
    :cond_1
    sget-object v3, Lcom/microsoft/live/LiveConnectClient;->HTTP_CLIENT:Lorg/apache/http/client/HttpClient;

    return-object v3

    .line 504
    .end local v0    # "cm":Lorg/apache/http/conn/ClientConnectionManager;
    .end local v2    # "schemeRegistry":Lorg/apache/http/conn/scheme/SchemeRegistry;
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method private static handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p0, "method"    # Ljava/lang/String;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "e"    # Lcom/microsoft/live/LiveOperationException;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 548
    new-instance v2, Lcom/microsoft/live/LiveOperation$Builder;

    invoke-direct {v2, p0, p1}, Lcom/microsoft/live/LiveOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Lcom/microsoft/live/LiveOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/microsoft/live/LiveOperation$Builder;->build()Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    .line 550
    .local v0, "operation":Lcom/microsoft/live/LiveOperation;
    new-instance v1, Lcom/microsoft/live/LiveConnectClient$OperationObserver;

    invoke-direct {v1, v0, p3}, Lcom/microsoft/live/LiveConnectClient$OperationObserver;-><init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveOperationListener;)V

    .line 552
    .local v1, "requestListener":Lcom/microsoft/live/LiveConnectClient$OperationObserver;
    invoke-virtual {v1, p2}, Lcom/microsoft/live/LiveConnectClient$OperationObserver;->onError(Lcom/microsoft/live/LiveOperationException;)V

    .line 553
    return-object v0
.end method

.method private static handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p0, "method"    # Ljava/lang/String;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "e"    # Lcom/microsoft/live/LiveOperationException;
    .param p3, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 570
    new-instance v2, Lcom/microsoft/live/LiveOperation$Builder;

    invoke-direct {v2, p0, p1}, Lcom/microsoft/live/LiveOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Lcom/microsoft/live/LiveOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/microsoft/live/LiveOperation$Builder;->build()Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    .line 571
    .local v0, "operation":Lcom/microsoft/live/LiveOperation;
    new-instance v1, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;

    invoke-direct {v1, v0, p3}, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;-><init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveUploadOperationListener;)V

    .line 573
    .local v1, "requestListener":Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
    invoke-virtual {v1, p2}, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;->onError(Lcom/microsoft/live/LiveOperationException;)V

    .line 574
    return-object v0
.end method

.method private static toByteArray(Ljava/io/InputStream;)[B
    .locals 6
    .param p0, "is"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 585
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 586
    .local v1, "byteOut":Ljava/io/ByteArrayOutputStream;
    new-instance v4, Ljava/io/BufferedOutputStream;

    invoke-direct {v4, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 587
    .local v4, "out":Ljava/io/OutputStream;
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, p0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 588
    .end local p0    # "is":Ljava/io/InputStream;
    .local v3, "is":Ljava/io/InputStream;
    sget v5, Lcom/microsoft/live/LiveConnectClient;->BUFFER_SIZE:I

    new-array v0, v5, [B

    .line 592
    .local v0, "buffer":[B
    :goto_0
    :try_start_0
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    .local v2, "bytesRead":I
    const/4 v5, -0x1

    if-ne v2, v5, :cond_0

    .line 597
    invoke-static {v3}, Lcom/microsoft/live/LiveConnectClient;->closeSilently(Ljava/io/Closeable;)V

    .line 598
    invoke-static {v4}, Lcom/microsoft/live/LiveConnectClient;->closeSilently(Ljava/io/Closeable;)V

    .line 601
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    return-object v5

    .line 593
    :cond_0
    const/4 v5, 0x0

    :try_start_1
    invoke-virtual {v4, v0, v5, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 595
    .end local v2    # "bytesRead":I
    :catchall_0
    move-exception v5

    .line 597
    invoke-static {v3}, Lcom/microsoft/live/LiveConnectClient;->closeSilently(Ljava/io/Closeable;)V

    .line 598
    invoke-static {v4}, Lcom/microsoft/live/LiveConnectClient;->closeSilently(Ljava/io/Closeable;)V

    .line 599
    throw v5
.end method


# virtual methods
.method public copy(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 658
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 659
    const-string v1, "destination"

    invoke-static {p2, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 661
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createCopyRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/CopyRequest;

    move-result-object v0

    .line 662
    .local v0, "request":Lcom/microsoft/live/CopyRequest;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public copyAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 685
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->copyAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public copyAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 710
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 711
    const-string v2, "destination"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    if-nez p3, :cond_0

    .line 713
    sget-object p3, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 718
    :cond_0
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createCopyRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/CopyRequest;
    :try_end_0
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 723
    .local v1, "request":Lcom/microsoft/live/CopyRequest;
    invoke-direct {p0, v1, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    .end local v1    # "request":Lcom/microsoft/live/CopyRequest;
    :goto_0
    return-object v2

    .line 719
    :catch_0
    move-exception v0

    .line 720
    .local v0, "e":Lcom/microsoft/live/LiveOperationException;
    const-string v2, "COPY"

    invoke-static {v2, p1, v0, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    goto :goto_0
.end method

.method public delete(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 738
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 740
    new-instance v0, Lcom/microsoft/live/DeleteRequest;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v0, v1, v2, p1}, Lcom/microsoft/live/DeleteRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 742
    .local v0, "request":Lcom/microsoft/live/DeleteRequest;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public deleteAsync(Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 761
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/microsoft/live/LiveConnectClient;->deleteAsync(Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public deleteAsync(Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p3, "userState"    # Ljava/lang/Object;

    .prologue
    .line 783
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 784
    if-nez p2, :cond_0

    .line 785
    sget-object p2, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 788
    :cond_0
    new-instance v0, Lcom/microsoft/live/DeleteRequest;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v0, v1, v2, p1}, Lcom/microsoft/live/DeleteRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 791
    .local v0, "request":Lcom/microsoft/live/DeleteRequest;
    invoke-direct {p0, v0, p2, p3}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public download(Ljava/lang/String;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 804
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 806
    new-instance v1, Lcom/microsoft/live/DownloadRequest;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v4, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v1, v3, v4, p1}, Lcom/microsoft/live/DownloadRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 809
    .local v1, "request":Lcom/microsoft/live/DownloadRequest;
    new-instance v3, Lcom/microsoft/live/LiveDownloadOperation$Builder;

    invoke-virtual {v1}, Lcom/microsoft/live/DownloadRequest;->getMethod()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/microsoft/live/DownloadRequest;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/microsoft/live/LiveDownloadOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->build()Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v0

    .line 811
    .local v0, "operation":Lcom/microsoft/live/LiveDownloadOperation;
    new-instance v3, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;

    invoke-direct {v3, v0}, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;-><init>(Lcom/microsoft/live/LiveDownloadOperation;)V

    invoke-virtual {v1, v3}, Lcom/microsoft/live/DownloadRequest;->addObserver(Lcom/microsoft/live/ApiRequest$Observer;)V

    .line 813
    invoke-virtual {v1}, Lcom/microsoft/live/DownloadRequest;->execute()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/InputStream;

    .line 814
    .local v2, "stream":Ljava/io/InputStream;
    invoke-virtual {v0, v2}, Lcom/microsoft/live/LiveDownloadOperation;->setStream(Ljava/io/InputStream;)V

    .line 816
    return-object v0
.end method

.method public downloadAsync(Ljava/lang/String;Lcom/microsoft/live/LiveDownloadOperationListener;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;

    .prologue
    .line 841
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/microsoft/live/LiveConnectClient;->downloadAsync(Ljava/lang/String;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v0

    return-object v0
.end method

.method public downloadAsync(Ljava/lang/String;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;
    .param p3, "userState"    # Ljava/lang/Object;

    .prologue
    .line 868
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 869
    if-nez p2, :cond_0

    .line 870
    sget-object p2, Lcom/microsoft/live/LiveConnectClient;->NULL_DOWNLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveDownloadOperationListener;

    .line 873
    :cond_0
    new-instance v0, Lcom/microsoft/live/DownloadRequest;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v0, v1, v2, p1}, Lcom/microsoft/live/DownloadRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 874
    .local v0, "request":Lcom/microsoft/live/DownloadRequest;
    invoke-direct {p0, v0, p2, p3}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v1

    return-object v1
.end method

.method public downloadAsync(Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/LiveDownloadOperationListener;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .param p3, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;

    .prologue
    .line 880
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->downloadAsync(Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v0

    return-object v0
.end method

.method public downloadAsync(Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .param p3, "listener"    # Lcom/microsoft/live/LiveDownloadOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 887
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 888
    if-nez p3, :cond_0

    .line 889
    sget-object p3, Lcom/microsoft/live/LiveConnectClient;->NULL_DOWNLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveDownloadOperationListener;

    .line 892
    :cond_0
    new-instance v2, Lcom/microsoft/live/DownloadRequest;

    iget-object v3, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v4, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v2, v3, v4, p1}, Lcom/microsoft/live/DownloadRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 893
    .local v2, "request":Lcom/microsoft/live/DownloadRequest;
    invoke-static {v2}, Lcom/microsoft/live/ApiRequestAsync;->newInstance(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v0

    .line 896
    .local v0, "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Ljava/io/InputStream;>;"
    new-instance v3, Lcom/microsoft/live/LiveDownloadOperation$Builder;

    invoke-virtual {v2}, Lcom/microsoft/live/DownloadRequest;->getMethod()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/microsoft/live/DownloadRequest;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/microsoft/live/LiveDownloadOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    invoke-virtual {v3, p4}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveDownloadOperation$Builder;

    move-result-object v3

    .line 898
    invoke-virtual {v3, v0}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveDownloadOperation$Builder;

    move-result-object v3

    .line 899
    invoke-virtual {v3}, Lcom/microsoft/live/LiveDownloadOperation$Builder;->build()Lcom/microsoft/live/LiveDownloadOperation;

    move-result-object v1

    .line 901
    .local v1, "operation":Lcom/microsoft/live/LiveDownloadOperation;
    new-instance v3, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;

    invoke-direct {v3, v1}, Lcom/microsoft/live/LiveConnectClient$ContentLengthObserver;-><init>(Lcom/microsoft/live/LiveDownloadOperation;)V

    invoke-virtual {v2, v3}, Lcom/microsoft/live/DownloadRequest;->addObserver(Lcom/microsoft/live/ApiRequest$Observer;)V

    .line 902
    new-instance v3, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;

    invoke-direct {v3, v1, p3, p2}, Lcom/microsoft/live/LiveConnectClient$FileDownloadObserver;-><init>(Lcom/microsoft/live/LiveDownloadOperation;Lcom/microsoft/live/LiveDownloadOperationListener;Ljava/io/File;)V

    invoke-virtual {v0, v3}, Lcom/microsoft/live/ApiRequestAsync;->addObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z

    .line 904
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v3}, Lcom/microsoft/live/ApiRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 906
    return-object v1
.end method

.method public get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 921
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 923
    new-instance v0, Lcom/microsoft/live/GetRequest;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v0, v1, v2, p1}, Lcom/microsoft/live/GetRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 924
    .local v0, "request":Lcom/microsoft/live/GetRequest;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public getAsync(Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 941
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/microsoft/live/LiveConnectClient;->getAsync(Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public getAsync(Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p3, "userState"    # Ljava/lang/Object;

    .prologue
    .line 959
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 960
    if-nez p2, :cond_0

    .line 961
    sget-object p2, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 964
    :cond_0
    new-instance v0, Lcom/microsoft/live/GetRequest;

    iget-object v1, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    iget-object v2, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    invoke-direct {v0, v1, v2, p1}, Lcom/microsoft/live/GetRequest;-><init>(Lcom/microsoft/live/LiveConnectSession;Lorg/apache/http/client/HttpClient;Ljava/lang/String;)V

    .line 965
    .local v0, "request":Lcom/microsoft/live/GetRequest;
    invoke-direct {p0, v0, p2, p3}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public getSession()Lcom/microsoft/live/LiveConnectSession;
    .locals 1

    .prologue
    .line 970
    iget-object v0, p0, Lcom/microsoft/live/LiveConnectClient;->session:Lcom/microsoft/live/LiveConnectSession;

    return-object v0
.end method

.method public move(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 987
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 988
    const-string v1, "destination"

    invoke-static {p2, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createMoveRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/MoveRequest;

    move-result-object v0

    .line 991
    .local v0, "request":Lcom/microsoft/live/MoveRequest;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public moveAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 1014
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->moveAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public moveAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1039
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 1040
    const-string v2, "destination"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1041
    if-nez p3, :cond_0

    .line 1042
    sget-object p3, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 1047
    :cond_0
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createMoveRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/MoveRequest;
    :try_end_0
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 1052
    .local v1, "request":Lcom/microsoft/live/MoveRequest;
    invoke-direct {p0, v1, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    .end local v1    # "request":Lcom/microsoft/live/MoveRequest;
    :goto_0
    return-object v2

    .line 1048
    :catch_0
    move-exception v0

    .line 1049
    .local v0, "e":Lcom/microsoft/live/LiveOperationException;
    const-string v2, "MOVE"

    invoke-static {v2, p1, v0, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    goto :goto_0
.end method

.method public post(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1088
    const-string v2, "body"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1097
    .local v1, "jsonBody":Lorg/json/JSONObject;
    invoke-virtual {p0, p1, v1}, Lcom/microsoft/live/LiveConnectClient;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    return-object v2

    .line 1093
    .end local v1    # "jsonBody":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 1094
    .local v0, "e":Lorg/json/JSONException;
    new-instance v2, Lcom/microsoft/live/LiveOperationException;

    const-string v3, "An error occured on the client during the operation."

    invoke-direct {v2, v3, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public post(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1068
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 1069
    const-string v1, "body"

    invoke-static {p2, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1071
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createPostRequest(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/PostRequest;

    move-result-object v0

    .line 1072
    .local v0, "request":Lcom/microsoft/live/PostRequest;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public postAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 1174
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->postAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public postAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1198
    const-string v2, "body"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1202
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1211
    .local v1, "jsonBody":Lorg/json/JSONObject;
    invoke-virtual {p0, p1, v1, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->postAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    .end local v1    # "jsonBody":Lorg/json/JSONObject;
    :goto_0
    return-object v2

    .line 1203
    :catch_0
    move-exception v0

    .line 1204
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, "POST"

    .line 1206
    new-instance v3, Lcom/microsoft/live/LiveOperationException;

    const-string v4, "An error occured on the client during the operation."

    invoke-direct {v3, v4, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1204
    invoke-static {v2, p1, v3, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    goto :goto_0
.end method

.method public postAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 1117
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->postAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public postAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1141
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 1142
    const-string v2, "body"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1143
    if-nez p3, :cond_0

    .line 1144
    sget-object p3, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 1149
    :cond_0
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createPostRequest(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/PostRequest;
    :try_end_0
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 1154
    .local v1, "request":Lcom/microsoft/live/PostRequest;
    invoke-direct {p0, v1, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    .end local v1    # "request":Lcom/microsoft/live/PostRequest;
    :goto_0
    return-object v2

    .line 1150
    :catch_0
    move-exception v0

    .line 1151
    .local v0, "e":Lcom/microsoft/live/LiveOperationException;
    const-string v2, "POST"

    invoke-static {v2, p1, v0, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    goto :goto_0
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1247
    const-string v2, "body"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1251
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1256
    .local v1, "jsonBody":Lorg/json/JSONObject;
    invoke-virtual {p0, p1, v1}, Lcom/microsoft/live/LiveConnectClient;->put(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    return-object v2

    .line 1252
    .end local v1    # "jsonBody":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 1253
    .local v0, "e":Lorg/json/JSONException;
    new-instance v2, Lcom/microsoft/live/LiveOperationException;

    const-string v3, "An error occured on the client during the operation."

    invoke-direct {v2, v3, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public put(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/LiveOperation;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1227
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 1228
    const-string v1, "body"

    invoke-static {p2, v1}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1230
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createPutRequest(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/PutRequest;

    move-result-object v0

    .line 1231
    .local v0, "request":Lcom/microsoft/live/PutRequest;
    invoke-direct {p0, v0}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v1

    return-object v1
.end method

.method public putAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 1333
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->putAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public putAsync(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1357
    const-string v2, "body"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1360
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1369
    .local v1, "jsonBody":Lorg/json/JSONObject;
    invoke-virtual {p0, p1, v1, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->putAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    .end local v1    # "jsonBody":Lorg/json/JSONObject;
    :goto_0
    return-object v2

    .line 1361
    :catch_0
    move-exception v0

    .line 1362
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, "PUT"

    .line 1364
    new-instance v3, Lcom/microsoft/live/LiveOperationException;

    const-string v4, "An error occured on the client during the operation."

    invoke-direct {v3, v4, v0}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1362
    invoke-static {v2, p1, v3, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    goto :goto_0
.end method

.method public putAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;

    .prologue
    .line 1276
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->putAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public putAsync(Ljava/lang/String;Lorg/json/JSONObject;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "body"    # Lorg/json/JSONObject;
    .param p3, "listener"    # Lcom/microsoft/live/LiveOperationListener;
    .param p4, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1300
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidRelativePath(Ljava/lang/String;)V

    .line 1301
    const-string v2, "body"

    invoke-static {p2, v2}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1302
    if-nez p3, :cond_0

    .line 1303
    sget-object p3, Lcom/microsoft/live/LiveConnectClient;->NULL_OPERATION_LISTENER:Lcom/microsoft/live/LiveOperationListener;

    .line 1308
    :cond_0
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/microsoft/live/LiveConnectClient;->createPutRequest(Ljava/lang/String;Lorg/json/JSONObject;)Lcom/microsoft/live/PutRequest;
    :try_end_0
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 1313
    .local v1, "request":Lcom/microsoft/live/PutRequest;
    invoke-direct {p0, v1, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->executeAsync(Lcom/microsoft/live/ApiRequest;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    .end local v1    # "request":Lcom/microsoft/live/PutRequest;
    :goto_0
    return-object v2

    .line 1309
    :catch_0
    move-exception v0

    .line 1310
    .local v0, "e":Lcom/microsoft/live/LiveOperationException;
    const-string v2, "PUT"

    invoke-static {v2, p1, v0, p3, p4}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    goto :goto_0
.end method

.method setHttpClient(Lorg/apache/http/client/HttpClient;)V
    .locals 1
    .param p1, "client"    # Lorg/apache/http/client/HttpClient;

    .prologue
    .line 1752
    sget-boolean v0, Lcom/microsoft/live/LiveConnectClient;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 1753
    :cond_0
    iput-object p1, p0, Lcom/microsoft/live/LiveConnectClient;->httpClient:Lorg/apache/http/client/HttpClient;

    .line 1754
    return-void
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1443
    sget-object v0, Lcom/microsoft/live/OverwriteOption;->DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/LiveOperation;
    .locals 9
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/File;
    .param p4, "overwrite"    # Lcom/microsoft/live/OverwriteOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1461
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 1462
    const-string v0, "filename"

    invoke-static {p2, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1463
    const-string v0, "file"

    invoke-static {p3, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1464
    const-string v0, "overwrite"

    invoke-static {p4, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1466
    const/4 v3, 0x0

    .line 1468
    .local v3, "is":Ljava/io/InputStream;
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    .end local v3    # "is":Ljava/io/InputStream;
    invoke-direct {v3, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1477
    .restart local v3    # "is":Ljava/io/InputStream;
    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p4

    .line 1474
    invoke-direct/range {v0 .. v6}, Lcom/microsoft/live/LiveConnectClient;->createUploadRequest(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;JLcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/UploadRequest;

    move-result-object v8

    .line 1479
    .local v8, "request":Lcom/microsoft/live/UploadRequest;
    invoke-direct {p0, v8}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0

    .line 1469
    .end local v3    # "is":Ljava/io/InputStream;
    .end local v8    # "request":Lcom/microsoft/live/UploadRequest;
    :catch_0
    move-exception v7

    .line 1470
    .local v7, "e":Ljava/io/FileNotFoundException;
    new-instance v0, Lcom/microsoft/live/LiveOperationException;

    const-string v1, "An error occured on the client during the operation."

    invoke-direct {v0, v1, v7}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/microsoft/live/LiveOperation;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1387
    sget-object v0, Lcom/microsoft/live/OverwriteOption;->DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/microsoft/live/LiveConnectClient;->upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public upload(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/LiveOperation;
    .locals 10
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/InputStream;
    .param p4, "overwrite"    # Lcom/microsoft/live/OverwriteOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/microsoft/live/LiveOperationException;
        }
    .end annotation

    .prologue
    .line 1405
    invoke-static {p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 1406
    const-string v0, "filename"

    invoke-static {p2, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1407
    const-string v0, "file"

    invoke-static {p3, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1408
    const-string v0, "overwrite"

    invoke-static {p4, v0}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1415
    :try_start_0
    invoke-static {p3}, Lcom/microsoft/live/LiveConnectClient;->toByteArray(Ljava/io/InputStream;)[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 1422
    .local v7, "bytes":[B
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1423
    array-length v0, v7

    int-to-long v4, v0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p4

    .line 1420
    invoke-direct/range {v0 .. v6}, Lcom/microsoft/live/LiveConnectClient;->createUploadRequest(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;JLcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/UploadRequest;

    move-result-object v9

    .line 1425
    .local v9, "request":Lcom/microsoft/live/UploadRequest;
    invoke-direct {p0, v9}, Lcom/microsoft/live/LiveConnectClient;->execute(Lcom/microsoft/live/ApiRequest;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0

    .line 1416
    .end local v7    # "bytes":[B
    .end local v9    # "request":Lcom/microsoft/live/UploadRequest;
    :catch_0
    move-exception v8

    .line 1417
    .local v8, "e":Ljava/io/IOException;
    new-instance v0, Lcom/microsoft/live/LiveOperationException;

    const-string v1, "An error occured on the client during the operation."

    invoke-direct {v0, v1, v8}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/LiveUploadOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/File;
    .param p4, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;

    .prologue
    .line 1641
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/microsoft/live/LiveConnectClient;->uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/File;
    .param p4, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;
    .param p5, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1670
    .line 1674
    sget-object v4, Lcom/microsoft/live/OverwriteOption;->DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    .line 1670
    invoke-virtual/range {v0 .. v6}, Lcom/microsoft/live/LiveConnectClient;->uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/OverwriteOption;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/microsoft/live/OverwriteOption;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 16
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/File;
    .param p4, "overwrite"    # Lcom/microsoft/live/OverwriteOption;
    .param p5, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;
    .param p6, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1705
    invoke-static/range {p1 .. p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 1706
    const-string v3, "filename"

    move-object/from16 v0, p2

    invoke-static {v0, v3}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1707
    const-string v3, "file"

    move-object/from16 v0, p3

    invoke-static {v0, v3}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1708
    const-string v3, "overwrite"

    move-object/from16 v0, p4

    invoke-static {v0, v3}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1709
    if-nez p5, :cond_0

    .line 1710
    sget-object p5, Lcom/microsoft/live/LiveConnectClient;->NULL_UPLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveUploadOperationListener;

    .line 1717
    :cond_0
    :try_start_0
    new-instance v6, Ljava/io/FileInputStream;

    move-object/from16 v0, p3

    invoke-direct {v6, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1718
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->length()J

    move-result-wide v7

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v9, p4

    .line 1715
    invoke-direct/range {v3 .. v9}, Lcom/microsoft/live/LiveConnectClient;->createUploadRequest(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;JLcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/UploadRequest;
    :try_end_0
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v15

    .line 1728
    .local v15, "request":Lcom/microsoft/live/UploadRequest;
    invoke-static {v15}, Lcom/microsoft/live/ApiRequestAsync;->newInstance(Lcom/microsoft/live/EntityEnclosingApiRequest;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v10

    .line 1730
    .local v10, "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Lorg/json/JSONObject;>;"
    new-instance v3, Lcom/microsoft/live/LiveOperation$Builder;

    invoke-virtual {v15}, Lcom/microsoft/live/UploadRequest;->getMethod()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15}, Lcom/microsoft/live/UploadRequest;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/microsoft/live/LiveOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1731
    move-object/from16 v0, p6

    invoke-virtual {v3, v0}, Lcom/microsoft/live/LiveOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v3

    .line 1732
    invoke-virtual {v3, v10}, Lcom/microsoft/live/LiveOperation$Builder;->apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v3

    .line 1733
    invoke-virtual {v3}, Lcom/microsoft/live/LiveOperation$Builder;->build()Lcom/microsoft/live/LiveOperation;

    move-result-object v13

    .line 1735
    .local v13, "operation":Lcom/microsoft/live/LiveOperation;
    new-instance v14, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;

    move-object/from16 v0, p5

    invoke-direct {v14, v13, v0}, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;-><init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveUploadOperationListener;)V

    .line 1737
    .local v14, "operationListener":Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
    invoke-virtual {v10, v14}, Lcom/microsoft/live/ApiRequestAsync;->addObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z

    .line 1738
    invoke-virtual {v10, v14}, Lcom/microsoft/live/ApiRequestAsync;->addProgressObserver(Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;)Z

    .line 1739
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Void;

    invoke-virtual {v10, v3}, Lcom/microsoft/live/ApiRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1741
    .end local v10    # "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Lorg/json/JSONObject;>;"
    .end local v13    # "operation":Lcom/microsoft/live/LiveOperation;
    .end local v14    # "operationListener":Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
    .end local v15    # "request":Lcom/microsoft/live/UploadRequest;
    :goto_0
    return-object v13

    .line 1720
    :catch_0
    move-exception v11

    .line 1721
    .local v11, "e":Lcom/microsoft/live/LiveOperationException;
    const-string v3, "PUT"

    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    invoke-static {v3, v0, v11, v1, v2}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v13

    goto :goto_0

    .line 1722
    .end local v11    # "e":Lcom/microsoft/live/LiveOperationException;
    :catch_1
    move-exception v11

    .line 1724
    .local v11, "e":Ljava/io/FileNotFoundException;
    new-instance v12, Lcom/microsoft/live/LiveOperationException;

    const-string v3, "An error occured on the client during the operation."

    invoke-direct {v12, v3, v11}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1725
    .local v12, "exception":Lcom/microsoft/live/LiveOperationException;
    const-string v3, "PUT"

    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    invoke-static {v3, v0, v12, v1, v2}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v13

    goto :goto_0
.end method

.method public uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/LiveUploadOperationListener;)Lcom/microsoft/live/LiveOperation;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "input"    # Ljava/io/InputStream;
    .param p4, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;

    .prologue
    .line 1579
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/microsoft/live/LiveConnectClient;->uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "input"    # Ljava/io/InputStream;
    .param p4, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;
    .param p5, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1608
    .line 1612
    sget-object v4, Lcom/microsoft/live/OverwriteOption;->DoNotOverwrite:Lcom/microsoft/live/OverwriteOption;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    .line 1608
    invoke-virtual/range {v0 .. v6}, Lcom/microsoft/live/LiveConnectClient;->uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/OverwriteOption;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v0

    return-object v0
.end method

.method public uploadAsync(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/microsoft/live/OverwriteOption;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;
    .locals 17
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "filename"    # Ljava/lang/String;
    .param p3, "file"    # Ljava/io/InputStream;
    .param p4, "overwrite"    # Lcom/microsoft/live/OverwriteOption;
    .param p5, "listener"    # Lcom/microsoft/live/LiveUploadOperationListener;
    .param p6, "userState"    # Ljava/lang/Object;

    .prologue
    .line 1508
    invoke-static/range {p1 .. p1}, Lcom/microsoft/live/LiveConnectClient;->assertValidPath(Ljava/lang/String;)V

    .line 1509
    const-string v3, "filename"

    move-object/from16 v0, p2

    invoke-static {v0, v3}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNullOrEmpty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1510
    const-string v3, "file"

    move-object/from16 v0, p3

    invoke-static {v0, v3}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1511
    const-string v3, "overwrite"

    move-object/from16 v0, p4

    invoke-static {v0, v3}, Lcom/microsoft/live/LiveConnectUtils;->assertNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1512
    if-nez p5, :cond_0

    .line 1513
    sget-object p5, Lcom/microsoft/live/LiveConnectClient;->NULL_UPLOAD_OPERATION_LISTENER:Lcom/microsoft/live/LiveUploadOperationListener;

    .line 1521
    :cond_0
    :try_start_0
    invoke-static/range {p3 .. p3}, Lcom/microsoft/live/LiveConnectClient;->toByteArray(Ljava/io/InputStream;)[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v11

    .line 1532
    .local v11, "bytes":[B
    :try_start_1
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-direct {v6, v11}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1533
    array-length v3, v11

    int-to-long v7, v3

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v9, p4

    .line 1530
    invoke-direct/range {v3 .. v9}, Lcom/microsoft/live/LiveConnectClient;->createUploadRequest(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;JLcom/microsoft/live/OverwriteOption;)Lcom/microsoft/live/UploadRequest;
    :try_end_1
    .catch Lcom/microsoft/live/LiveOperationException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v16

    .line 1539
    .local v16, "request":Lcom/microsoft/live/UploadRequest;
    invoke-static/range {v16 .. v16}, Lcom/microsoft/live/ApiRequestAsync;->newInstance(Lcom/microsoft/live/EntityEnclosingApiRequest;)Lcom/microsoft/live/ApiRequestAsync;

    move-result-object v10

    .line 1541
    .local v10, "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Lorg/json/JSONObject;>;"
    new-instance v3, Lcom/microsoft/live/LiveOperation$Builder;

    invoke-virtual/range {v16 .. v16}, Lcom/microsoft/live/UploadRequest;->getMethod()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {v16 .. v16}, Lcom/microsoft/live/UploadRequest;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/microsoft/live/LiveOperation$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1542
    move-object/from16 v0, p6

    invoke-virtual {v3, v0}, Lcom/microsoft/live/LiveOperation$Builder;->userState(Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v3

    .line 1543
    invoke-virtual {v3, v10}, Lcom/microsoft/live/LiveOperation$Builder;->apiRequestAsync(Lcom/microsoft/live/ApiRequestAsync;)Lcom/microsoft/live/LiveOperation$Builder;

    move-result-object v3

    .line 1544
    invoke-virtual {v3}, Lcom/microsoft/live/LiveOperation$Builder;->build()Lcom/microsoft/live/LiveOperation;

    move-result-object v14

    .line 1546
    .local v14, "operation":Lcom/microsoft/live/LiveOperation;
    new-instance v15, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;

    move-object/from16 v0, p5

    invoke-direct {v15, v14, v0}, Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;-><init>(Lcom/microsoft/live/LiveOperation;Lcom/microsoft/live/LiveUploadOperationListener;)V

    .line 1548
    .local v15, "operationListener":Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
    invoke-virtual {v10, v15}, Lcom/microsoft/live/ApiRequestAsync;->addObserver(Lcom/microsoft/live/ApiRequestAsync$Observer;)Z

    .line 1549
    invoke-virtual {v10, v15}, Lcom/microsoft/live/ApiRequestAsync;->addProgressObserver(Lcom/microsoft/live/ApiRequestAsync$ProgressObserver;)Z

    .line 1550
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Void;

    invoke-virtual {v10, v3}, Lcom/microsoft/live/ApiRequestAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1552
    .end local v10    # "asyncRequest":Lcom/microsoft/live/ApiRequestAsync;, "Lcom/microsoft/live/ApiRequestAsync<Lorg/json/JSONObject;>;"
    .end local v11    # "bytes":[B
    .end local v14    # "operation":Lcom/microsoft/live/LiveOperation;
    .end local v15    # "operationListener":Lcom/microsoft/live/LiveConnectClient$UploadRequestListener;
    .end local v16    # "request":Lcom/microsoft/live/UploadRequest;
    :goto_0
    return-object v14

    .line 1522
    :catch_0
    move-exception v12

    .line 1524
    .local v12, "e":Ljava/io/IOException;
    new-instance v13, Lcom/microsoft/live/LiveOperationException;

    const-string v3, "An error occured on the client during the operation."

    invoke-direct {v13, v3, v12}, Lcom/microsoft/live/LiveOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1525
    .local v13, "exception":Lcom/microsoft/live/LiveOperationException;
    const-string v3, "PUT"

    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    invoke-static {v3, v0, v13, v1, v2}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v14

    goto :goto_0

    .line 1535
    .end local v12    # "e":Ljava/io/IOException;
    .end local v13    # "exception":Lcom/microsoft/live/LiveOperationException;
    .restart local v11    # "bytes":[B
    :catch_1
    move-exception v12

    .line 1536
    .local v12, "e":Lcom/microsoft/live/LiveOperationException;
    const-string v3, "PUT"

    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    invoke-static {v3, v0, v12, v1, v2}, Lcom/microsoft/live/LiveConnectClient;->handleException(Ljava/lang/String;Ljava/lang/String;Lcom/microsoft/live/LiveOperationException;Lcom/microsoft/live/LiveUploadOperationListener;Ljava/lang/Object;)Lcom/microsoft/live/LiveOperation;

    move-result-object v14

    goto :goto_0
.end method
