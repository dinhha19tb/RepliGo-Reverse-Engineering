.class public Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;
.super Ljava/lang/Object;
.source "BoxFileUpload.java"


# instance fields
.field private final mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;)V
    .locals 0
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    .line 34
    return-void
.end method

.method private isInterruptedMultipartException(Lcom/box/restclientv2/exceptions/BoxRestException;)Z
    .locals 2
    .param p1, "e"    # Lcom/box/restclientv2/exceptions/BoxRestException;

    .prologue
    .line 110
    invoke-virtual {p1}, Lcom/box/restclientv2/exceptions/BoxRestException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 111
    .local v0, "t":Ljava/lang/Throwable;
    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener$InterruptedMultipartException;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public execute(Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 6
    .param p1, "manager"    # Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 55
    new-instance v2, Lcom/box/boxjavalibv2/requests/UploadFileRequest;

    iget-object v4, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-virtual {p1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v5

    invoke-direct {v2, v4, v5, p2}, Lcom/box/boxjavalibv2/requests/UploadFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)V

    .line 57
    .local v2, "request":Lcom/box/boxjavalibv2/requests/UploadFileRequest;
    :try_start_0
    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v5

    invoke-virtual {p1, v2, v4, v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getResponseAndParse(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v3

    .line 58
    .local v3, "result":Ljava/lang/Object;
    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILES:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p1, v4, v3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->tryCastObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    .line 59
    .local v0, "collection":Lcom/box/boxjavalibv2/dao/BoxCollection;
    invoke-static {v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getFiles(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/box/boxjavalibv2/dao/BoxFile;
    :try_end_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v4

    .line 61
    .end local v0    # "collection":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .end local v3    # "result":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 62
    .local v1, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-direct {p0, v1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->isInterruptedMultipartException(Lcom/box/restclientv2/exceptions/BoxRestException;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 63
    new-instance v4, Ljava/lang/InterruptedException;

    invoke-direct {v4}, Ljava/lang/InterruptedException;-><init>()V

    throw v4

    .line 66
    :cond_0
    throw v1
.end method

.method public execute(Ljava/lang/String;Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 6
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "manager"    # Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 90
    new-instance v1, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;

    iget-object v4, p0, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->mConfig:Lcom/box/restclientv2/interfaces/IBoxConfig;

    invoke-virtual {p2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v5

    invoke-direct {v1, v4, v5, p1, p3}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)V

    .line 92
    .local v1, "request":Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;
    :try_start_0
    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v5

    invoke-virtual {p2, v1, v4, v5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getResponseAndParse(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v2

    .line 93
    .local v2, "result":Ljava/lang/Object;
    sget-object v4, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p2, v4, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->tryCastObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/box/boxjavalibv2/dao/BoxCollection;

    .line 94
    .local v3, "versions":Lcom/box/boxjavalibv2/dao/BoxCollection;
    invoke-virtual {v3}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getTotalCount()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_0

    .line 95
    new-instance v4, Lcom/box/boxjavalibv2/exceptions/BoxMalformedResponseException;

    invoke-virtual {v1}, Lcom/box/boxjavalibv2/requests/UploadNewVersionFileRequest;->getExpectedResponseCode()I

    move-result v5

    invoke-direct {v4, v5}, Lcom/box/boxjavalibv2/exceptions/BoxMalformedResponseException;-><init>(I)V

    throw v4
    :try_end_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    .end local v2    # "result":Ljava/lang/Object;
    .end local v3    # "versions":Lcom/box/boxjavalibv2/dao/BoxCollection;
    :catch_0
    move-exception v0

    .line 100
    .local v0, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    invoke-direct {p0, v0}, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->isInterruptedMultipartException(Lcom/box/restclientv2/exceptions/BoxRestException;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 101
    new-instance v4, Ljava/lang/InterruptedException;

    invoke-direct {v4}, Ljava/lang/InterruptedException;-><init>()V

    throw v4

    .line 97
    .end local v0    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    .restart local v2    # "result":Ljava/lang/Object;
    .restart local v3    # "versions":Lcom/box/boxjavalibv2/dao/BoxCollection;
    :cond_0
    :try_start_1
    invoke-virtual {v3}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/box/boxjavalibv2/dao/BoxFile;
    :try_end_1
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v4

    .line 104
    .end local v2    # "result":Ljava/lang/Object;
    .end local v3    # "versions":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .restart local v0    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    :cond_1
    throw v0
.end method
