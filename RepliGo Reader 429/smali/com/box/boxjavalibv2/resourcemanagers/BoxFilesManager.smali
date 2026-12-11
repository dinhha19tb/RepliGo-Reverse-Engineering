.class public Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;
.super Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;
.source "BoxFilesManager.java"


# direct methods
.method public constructor <init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V
    .locals 0
    .param p1, "config"    # Lcom/box/restclientv2/interfaces/IBoxConfig;
    .param p2, "resourceHub"    # Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .param p4, "auth"    # Lcom/box/restclientv2/interfaces/IBoxRequestAuth;
    .param p5, "restClient"    # Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    .prologue
    .line 61
    invoke-direct/range {p0 .. p5}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/restclientv2/interfaces/IBoxRESTClient;)V

    .line 62
    return-void
.end method

.method public static getFileVersions(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;
    .locals 5
    .param p0, "collection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/box/boxjavalibv2/dao/BoxCollection;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxFileVersion;",
            ">;"
        }
    .end annotation

    .prologue
    .line 466
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 467
    .local v0, "files":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxFileVersion;>;"
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v1

    .line 468
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 473
    return-object v0

    .line 468
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .line 469
    .local v2, "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    instance-of v4, v2, Lcom/box/boxjavalibv2/dao/BoxFileVersion;

    if-eqz v4, :cond_0

    .line 470
    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxFileVersion;

    .end local v2    # "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static getFiles(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;
    .locals 5
    .param p0, "collection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/box/boxjavalibv2/dao/BoxCollection;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxFile;",
            ">;"
        }
    .end annotation

    .prologue
    .line 448
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 449
    .local v0, "files":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxFile;>;"
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v1

    .line 450
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 455
    return-object v0

    .line 450
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .line 451
    .local v2, "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    instance-of v4, v2, Lcom/box/boxjavalibv2/dao/BoxFile;

    if-eqz v4, :cond_0

    .line 452
    check-cast v2, Lcom/box/boxjavalibv2/dao/BoxFile;

    .end local v2    # "object":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method


# virtual methods
.method public copyFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 1
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 248
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, p2, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->copyItem(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    return-object v0
.end method

.method public createSharedLink(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 1
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 416
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, p2, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->createSharedLink(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    return-object v0
.end method

.method public deleteFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V
    .locals 3
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 120
    new-instance v0, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/box/boxjavalibv2/requests/DeleteFileRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V

    .line 121
    .local v0, "request":Lcom/box/boxjavalibv2/requests/DeleteFileRequest;
    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->executeRequestWithNoResponseBody(Lcom/box/restclientv2/requests/DefaultBoxRequest;)V

    .line 122
    return-void
.end method

.method public deleteTrashFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 137
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, v0, p2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->deleteTrashItem(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)V

    .line 138
    return-void
.end method

.method public downloadFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Ljava/io/InputStream;
    .locals 3
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 300
    new-instance v0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/restclientv2/interfaces/IBoxRESTClient;Ljava/lang/String;)V

    .line 301
    .local v0, "download":Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Ljava/io/InputStream;

    move-result-object v1

    return-object v1
.end method

.method public downloadFile(Ljava/lang/String;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 3
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "destination"    # Ljava/io/File;
    .param p3, "listener"    # Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;
    .param p4, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 277
    new-instance v0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/restclientv2/interfaces/IBoxRESTClient;Ljava/lang/String;)V

    .line 278
    .local v0, "download":Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;
    invoke-virtual {v0, p3}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->setProgressListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V

    .line 279
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {v0, v1, p2, v2, p4}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 280
    return-void
.end method

.method public downloadFile(Ljava/lang/String;[Ljava/io/OutputStream;Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V
    .locals 3
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "outputStreams"    # [Ljava/io/OutputStream;
    .param p3, "listener"    # Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;
    .param p4, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/IOException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Ljava/lang/InterruptedException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 328
    new-instance v0, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/restclientv2/interfaces/IBoxRESTClient;Ljava/lang/String;)V

    .line 329
    .local v0, "download":Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;
    invoke-virtual {v0, p3}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->setProgressListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V

    .line 330
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {v0, v1, p2, v2, p4}, Lcom/box/boxjavalibv2/filetransfer/BoxFileDownload;->execute(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;[Ljava/io/OutputStream;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 331
    return-void
.end method

.method public downloadThumbnail(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;)Ljava/io/InputStream;
    .locals 7
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "extension"    # Ljava/lang/String;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 204
    new-instance v0, Lcom/box/boxjavalibv2/requests/ThumbnailRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/ThumbnailRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;)V

    .line 205
    .local v0, "request":Lcom/box/boxjavalibv2/requests/ThumbnailRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/ThumbnailRequest;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V

    .line 206
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/box/restclientv2/interfaces/IBoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v6

    check-cast v6, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 207
    .local v6, "response":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    new-instance v1, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;

    invoke-direct {v1}, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;-><init>()V

    invoke-virtual {v1, v6}, Lcom/box/restclientv2/responseparsers/DefaultFileResponseParser;->parse(Lcom/box/restclientv2/interfaces/IBoxResponse;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/InputStream;

    return-object v1
.end method

.method public getFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 1
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 81
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, p2, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getItem(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    return-object v0
.end method

.method public getFileComments(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxCollection;
    .locals 3
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 436
    new-instance v0, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 437
    .local v0, "request":Lcom/box/boxjavalibv2/requests/GetFileCommentsRequest;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->COMMENTS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxCollection;

    return-object v1
.end method

.method public getFileVersions(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Ljava/util/List;
    .locals 4
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxFileVersion;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 372
    new-instance v1, Lcom/box/boxjavalibv2/requests/GetFileVersionsRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v2

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/box/boxjavalibv2/requests/GetFileVersionsRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)V

    .line 373
    .local v1, "request":Lcom/box/boxjavalibv2/requests/GetFileVersionsRequest;
    sget-object v2, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE_VERSIONS:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getResponseAndParseAndTryCast(Lcom/box/restclientv2/requests/DefaultBoxRequest;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    .line 374
    .local v0, "collection":Lcom/box/boxjavalibv2/dao/BoxCollection;
    invoke-static {v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getFileVersions(Lcom/box/boxjavalibv2/dao/BoxCollection;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method public getPreview(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;)Lcom/box/boxjavalibv2/dao/BoxPreview;
    .locals 10
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "extension"    # Ljava/lang/String;
    .param p3, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 175
    new-instance v0, Lcom/box/boxjavalibv2/requests/PreviewRequest;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/box/boxjavalibv2/requests/PreviewRequest;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;)V

    .line 176
    .local v0, "request":Lcom/box/boxjavalibv2/requests/PreviewRequest;
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getAuth()Lcom/box/restclientv2/interfaces/IBoxRequestAuth;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/requests/PreviewRequest;->setAuth(Lcom/box/restclientv2/interfaces/IBoxRequestAuth;)V

    .line 177
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getRestClient()Lcom/box/restclientv2/interfaces/IBoxRESTClient;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/box/restclientv2/interfaces/IBoxRESTClient;->execute(Lcom/box/restclientv2/interfaces/IBoxRequest;)Lcom/box/restclientv2/interfaces/IBoxResponse;

    move-result-object v8

    check-cast v8, Lcom/box/restclientv2/responses/DefaultBoxResponse;

    .line 178
    .local v8, "response":Lcom/box/restclientv2/responses/DefaultBoxResponse;
    new-instance v7, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;

    invoke-direct {v7}, Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;-><init>()V

    .line 179
    .local v7, "parser":Lcom/box/boxjavalibv2/responseparsers/PreviewResponseParser;
    new-instance v6, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getJSONParser()Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    move-result-object v1

    invoke-direct {v6, v1}, Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 180
    .local v6, "errorParser":Lcom/box/boxjavalibv2/responseparsers/ErrorResponseParser;
    invoke-virtual {v8, v7, v6}, Lcom/box/restclientv2/responses/DefaultBoxResponse;->parseResponse(Lcom/box/restclientv2/interfaces/IBoxResponseParser;Lcom/box/restclientv2/interfaces/IBoxResponseParser;)Ljava/lang/Object;

    move-result-object v9

    .line 182
    .local v9, "result":Ljava/lang/Object;
    sget-object v1, Lcom/box/boxjavalibv2/dao/BoxResourceType;->PREVIEW:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {p0, v1, v9}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->tryCastObject(Lcom/box/boxjavalibv2/dao/BoxResourceType;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxjavalibv2/dao/BoxPreview;

    return-object v1
.end method

.method public getTrashFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 1
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;
        }
    .end annotation

    .prologue
    .line 101
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, v0, p2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->getTrashItem(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;)Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    return-object v0
.end method

.method public restoreTrashFile(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;
        }
    .end annotation

    .prologue
    .line 153
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, v0, p2}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->restoreTrashItem(Ljava/lang/String;Lcom/box/boxjavalibv2/dao/BoxResourceType;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRestoreRequestObject;)Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    return-object v0
.end method

.method public updateFileInfo(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 1
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
        }
    .end annotation

    .prologue
    .line 396
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FILE:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-super {p0, p1, p2, v0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxItemsManager;->updateItemInfo(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;Lcom/box/boxjavalibv2/dao/BoxResourceType;)Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    return-object v0
.end method

.method public uploadFile(Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 2
    .param p1, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 227
    new-instance v0, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;)V

    .line 228
    .local v0, "upload":Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;
    invoke-virtual {v0, p0, p1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->execute(Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;

    move-result-object v1

    return-object v1
.end method

.method public uploadNewVersion(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;
    .locals 2
    .param p1, "fileId"    # Ljava/lang/String;
    .param p2, "requestObject"    # Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxServerException;,
            Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 351
    new-instance v0, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->getConfig()Lcom/box/restclientv2/interfaces/IBoxConfig;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;-><init>(Lcom/box/restclientv2/interfaces/IBoxConfig;)V

    .line 352
    .local v0, "upload":Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;
    invoke-virtual {v0, p1, p0, p2}, Lcom/box/boxjavalibv2/filetransfer/BoxFileUpload;->execute(Ljava/lang/String;Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;)Lcom/box/boxjavalibv2/dao/BoxFile;

    move-result-object v1

    return-object v1
.end method
