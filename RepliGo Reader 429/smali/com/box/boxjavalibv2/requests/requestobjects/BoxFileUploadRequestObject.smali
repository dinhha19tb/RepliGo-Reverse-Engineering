.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxFileUploadRequestObject.java"


# static fields
.field private static final KEY_CONTENT_CREATED_AT:Ljava/lang/String; = "content_created_at"

.field private static final KEY_CONTENT_MODIFIED_AT:Ljava/lang/String; = "content_modified_at"

.field private static final KEY_FILE_NAME:Ljava/lang/String; = "filename"

.field private static final KEY_NAME:Ljava/lang/String; = "name"

.field private static final KEY_PARENT:Ljava/lang/String; = "parent"

.field private static final METADATA:Ljava/lang/String; = "metadata"


# instance fields
.field private entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 36
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    .line 37
    return-void
.end method

.method private static getMetadataBody(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Lorg/apache/http/entity/mime/content/StringBody;
    .locals 5
    .param p0, "parentId"    # Ljava/lang/String;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;,
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 232
    new-instance v1, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 233
    .local v1, "parentEntity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v2, "id"

    invoke-virtual {v1, v2, p0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    new-instance v0, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;-><init>()V

    .line 236
    .local v0, "entity":Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
    const-string v2, "parent"

    invoke-virtual {v0, v2, v1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    const-string v2, "name"

    invoke-virtual {v0, v2, p1}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    new-instance v2, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-virtual {v0, p2}, Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;->toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;)V

    return-object v2
.end method

.method private static getNewFileMultipartEntity(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    .locals 4
    .param p0, "parentId"    # Ljava/lang/String;
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .param p2, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 198
    new-instance v1, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    sget-object v2, Lorg/apache/http/entity/mime/HttpMultipartMode;->BROWSER_COMPATIBLE:Lorg/apache/http/entity/mime/HttpMultipartMode;

    invoke-direct {v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;)V

    .line 199
    .local v1, "me":Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    const-string v2, "folder_id"

    new-instance v3, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-direct {v3, p0}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 200
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-static {v2}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 201
    .local v0, "date":Ljava/lang/String;
    const-string v2, "content_created_at"

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object v2

    if-nez v2, :cond_0

    .line 202
    const-string v2, "content_created_at"

    new-instance v3, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-direct {v3, v0}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 204
    :cond_0
    const-string v2, "content_modified_at"

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object v2

    if-nez v2, :cond_1

    .line 205
    const-string v2, "content_modified_at"

    new-instance v3, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-direct {v3, v0}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 208
    :cond_1
    new-instance v2, Lorg/apache/http/entity/mime/content/InputStreamBody;

    invoke-direct {v2, p1, p2}, Lorg/apache/http/entity/mime/content/InputStreamBody;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-virtual {v1, p2, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 210
    return-object v1
.end method

.method private static getNewFileMultipartEntity(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    .locals 7
    .param p0, "parentId"    # Ljava/lang/String;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Ljava/io/UnsupportedEncodingException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 215
    new-instance v1, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    sget-object v2, Lorg/apache/http/entity/mime/HttpMultipartMode;->BROWSER_COMPATIBLE:Lorg/apache/http/entity/mime/HttpMultipartMode;

    invoke-direct {v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;)V

    .line 216
    .local v1, "me":Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    const-string v2, "folder_id"

    new-instance v3, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-direct {v3, p0}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 217
    const-string v2, "filename"

    new-instance v3, Lorg/apache/http/entity/mime/content/FileBody;

    const-string v4, "filename"

    const-string v5, ""

    const-string v6, "UTF-8"

    invoke-direct {v3, p2, v4, v5, v6}, Lorg/apache/http/entity/mime/content/FileBody;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 218
    const-string v2, "metadata"

    invoke-static {p0, p1, p3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->getMetadataBody(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Lorg/apache/http/entity/mime/content/StringBody;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 219
    new-instance v2, Ljava/util/Date;

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-static {v2}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 220
    .local v0, "date":Ljava/lang/String;
    const-string v2, "content_created_at"

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object v2

    if-nez v2, :cond_0

    .line 221
    const-string v2, "content_created_at"

    new-instance v3, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-direct {v3, v0}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 223
    :cond_0
    const-string v2, "content_modified_at"

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object v2

    if-nez v2, :cond_1

    .line 224
    const-string v2, "content_modified_at"

    new-instance v3, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-direct {v3, v0}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 227
    :cond_1
    return-object v1
.end method

.method private static getNewVersionMultipartEntity(Ljava/lang/String;Ljava/io/File;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    .locals 6
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 242
    new-instance v0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    sget-object v1, Lorg/apache/http/entity/mime/HttpMultipartMode;->BROWSER_COMPATIBLE:Lorg/apache/http/entity/mime/HttpMultipartMode;

    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;)V

    .line 243
    .local v0, "me":Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    new-instance v1, Lorg/apache/http/entity/mime/content/FileBody;

    const-string v2, ""

    const-string v3, "UTF-8"

    invoke-direct {v1, p1, p0, v2, v3}, Lorg/apache/http/entity/mime/content/FileBody;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p0, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 245
    const-string v1, "content_modified_at"

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object v1

    if-nez v1, :cond_0

    .line 246
    const-string v1, "content_modified_at"

    new-instance v2, Lorg/apache/http/entity/mime/content/StringBody;

    new-instance v3, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-static {v3}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 248
    :cond_0
    return-object v0
.end method

.method private static getNewVersionMultipartEntity(Ljava/lang/String;Ljava/io/InputStream;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    .locals 4
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 253
    new-instance v0, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    sget-object v1, Lorg/apache/http/entity/mime/HttpMultipartMode;->BROWSER_COMPATIBLE:Lorg/apache/http/entity/mime/HttpMultipartMode;

    invoke-direct {v0, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;)V

    .line 254
    .local v0, "me":Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    new-instance v1, Lorg/apache/http/entity/mime/content/InputStreamBody;

    invoke-direct {v1, p1, p0}, Lorg/apache/http/entity/mime/content/InputStreamBody;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-virtual {v0, p0, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 256
    const-string v1, "content_modified_at"

    invoke-virtual {v0, v1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->getPart(Ljava/lang/String;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object v1

    if-nez v1, :cond_0

    .line 257
    const-string v1, "content_modified_at"

    new-instance v2, Lorg/apache/http/entity/mime/content/StringBody;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-static {v3}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 259
    :cond_0
    return-object v0
.end method

.method public static uploadFileRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 3
    .param p0, "parentId"    # Ljava/lang/String;
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "file"    # Ljava/io/File;
    .param p3, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;,
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 55
    :try_start_0
    new-instance v1, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;-><init>()V

    .line 56
    .local v1, "requestObject":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    invoke-static {p0, p1, p2, p3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->getNewFileMultipartEntity(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->setMultipartMIME(Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    return-object v2

    .line 58
    .end local v1    # "requestObject":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    :catch_0
    move-exception v0

    .line 59
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v2, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v2, v0}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v2
.end method

.method public static uploadFileRequestObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 3
    .param p0, "parentId"    # Ljava/lang/String;
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 78
    :try_start_0
    new-instance v1, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;-><init>()V

    invoke-static {p0, p2, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->getNewFileMultipartEntity(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->setMultipartMIME(Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    .line 80
    :catch_0
    move-exception v0

    .line 81
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v1, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v1, v0}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public static uploadNewVersionRequestObject(Ljava/lang/String;Ljava/io/File;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 98
    :try_start_0
    new-instance v1, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;-><init>()V

    invoke-static {p0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->getNewVersionMultipartEntity(Ljava/lang/String;Ljava/io/File;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->setMultipartMIME(Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    .line 100
    :catch_0
    move-exception v0

    .line 101
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v1, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v1, v0}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public static uploadNewVersionRequestObject(Ljava/lang/String;Ljava/io/InputStream;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 118
    :try_start_0
    new-instance v1, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;

    invoke-direct {v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;-><init>()V

    invoke-static {p0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->getNewVersionMultipartEntity(Ljava/lang/String;Ljava/io/InputStream;)Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->setMultipartMIME(Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    return-object v1

    .line 120
    :catch_0
    move-exception v0

    .line 121
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v1, Lcom/box/restclientv2/exceptions/BoxRestException;

    invoke-direct {v1, v0}, Lcom/box/restclientv2/exceptions/BoxRestException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method


# virtual methods
.method public getEntity()Lorg/apache/http/HttpEntity;
    .locals 1

    .prologue
    .line 192
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->prepareParts()V

    .line 193
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    return-object v0
.end method

.method public setContentMD5(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 1
    .param p1, "sha1"    # Ljava/lang/String;

    .prologue
    .line 149
    const-string v0, "Content-MD5"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 150
    return-object p0
.end method

.method public setIfMatch(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 1
    .param p1, "etag"    # Ljava/lang/String;

    .prologue
    .line 186
    const-string v0, "If-Match"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 187
    return-object p0
.end method

.method public setListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 1
    .param p1, "listener"    # Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;

    .prologue
    .line 137
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->setListener(Lcom/box/boxjavalibv2/interfaces/IFileTransferListener;)V

    .line 138
    return-object p0
.end method

.method public setLocalFileCreatedAt(Ljava/util/Date;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 4
    .param p1, "createdAt"    # Ljava/util/Date;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 161
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    const-string v1, "content_created_at"

    new-instance v2, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-static {p1}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 162
    return-object p0
.end method

.method public setLocalFileLastModifiedAt(Ljava/util/Date;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 4
    .param p1, "modifiedAt"    # Ljava/util/Date;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 173
    iget-object v0, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    const-string v1, "content_modified_at"

    new-instance v2, Lorg/apache/http/entity/mime/content/StringBody;

    invoke-static {p1}, Lcom/box/boxjavalibv2/utils/ISO8601DateParser;->toString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/http/entity/mime/content/StringBody;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 174
    return-object p0
.end method

.method public setMultipartMIME(Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;
    .locals 0
    .param p1, "mime"    # Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 126
    iput-object p1, p0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFileUploadRequestObject;->entity:Lcom/box/boxjavalibv2/httpentities/MultipartEntityWithProgressListener;

    .line 127
    return-object p0
.end method
