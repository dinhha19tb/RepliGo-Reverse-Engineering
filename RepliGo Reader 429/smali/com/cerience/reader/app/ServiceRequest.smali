.class public Lcom/cerience/reader/app/ServiceRequest;
.super Ljava/lang/Thread;
.source "ServiceRequest.java"


# static fields
.field public static final SAPI_ACTIVATE:Ljava/lang/String; = "activate"

.field public static final SAPI_CHECK_FOR_UPDATES:Ljava/lang/String; = "checkForUpdates"

.field public static final SAPI_DEACTIVATE:Ljava/lang/String; = "deactivate"

.field public static final SAPI_REGISTER:Ljava/lang/String; = "register"

.field private static SERVICE_END_POINT:Ljava/lang/String; = null

.field public static final SR_ERROR:Ljava/lang/String; = "Error"

.field public static final SR_SUCCESS:Ljava/lang/String; = "Success"


# instance fields
.field _cancelled:Z

.field _ctx:Landroid/content/Context;

.field _handler:Landroid/os/Handler;

.field _nvp:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field _progress:Landroid/app/ProgressDialog;

.field _request:Ljava/lang/String;

.field _response:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 47
    const-string v0, "https://www.cerience.com/service/reader/api/"

    sput-object v0, Lcom/cerience/reader/app/ServiceRequest;->SERVICE_END_POINT:Ljava/lang/String;

    .line 57
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 62
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_nvp:Ljava/util/Hashtable;

    .line 44
    return-void
.end method

.method private getPostEntity()Lorg/apache/http/client/entity/UrlEncodedFormEntity;
    .locals 7

    .prologue
    .line 70
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 73
    .local v2, "post":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "appver"

    iget-object v6, p0, Lcom/cerience/reader/app/ServiceRequest;->_ctx:Landroid/content/Context;

    invoke-static {v6}, Lcom/cerience/reader/app/Utils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "devname"

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "jdever"

    const-string v6, "3.5.1"

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "lang"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 78
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "locale"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    :cond_0
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "osplat"

    const-string v6, "an"

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    const-string v5, "osver"

    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v4, p0, Lcom/cerience/reader/app/ServiceRequest;->_nvp:Ljava/util/Hashtable;

    invoke-virtual {v4}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-nez v4, :cond_1

    .line 95
    :try_start_0
    new-instance v4, Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    const-string v5, "UTF-8"

    invoke-direct {v4, v2, v5}, Lorg/apache/http/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    :goto_1
    return-object v4

    .line 89
    :cond_1
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 90
    .local v1, "name":Ljava/lang/String;
    iget-object v4, p0, Lcom/cerience/reader/app/ServiceRequest;->_nvp:Ljava/util/Hashtable;

    invoke-virtual {v4, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 91
    .local v3, "value":Ljava/lang/String;
    new-instance v4, Lorg/apache/http/message/BasicNameValuePair;

    invoke-direct {v4, v1, v3}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 96
    .end local v1    # "name":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/String;
    :catch_0
    move-exception v4

    .line 98
    const/4 v4, 0x0

    goto :goto_1
.end method

.method private parseContent([B)Ljava/util/Hashtable;
    .locals 13
    .param p1, "content"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 102
    new-instance v7, Ljava/util/Hashtable;

    invoke-direct {v7}, Ljava/util/Hashtable;-><init>()V

    .line 104
    .local v7, "ht":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 105
    .local v0, "bis":Ljava/io/ByteArrayInputStream;
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v5

    .line 106
    .local v5, "factory":Ljavax/xml/parsers/DocumentBuilderFactory;
    invoke-virtual {v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    .line 107
    .local v1, "builder":Ljavax/xml/parsers/DocumentBuilder;
    invoke-virtual {v1, v0}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v3

    .line 110
    .local v3, "document":Lorg/w3c/dom/Document;
    invoke-interface {v3}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v10

    .line 111
    .local v10, "rootElement":Lorg/w3c/dom/Element;
    invoke-interface {v10}, Lorg/w3c/dom/Element;->normalize()V

    .line 114
    invoke-interface {v10}, Lorg/w3c/dom/Element;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v8

    .line 115
    .local v8, "node":Lorg/w3c/dom/Node;
    :goto_0
    if-nez v8, :cond_0

    .line 129
    .end local v0    # "bis":Ljava/io/ByteArrayInputStream;
    .end local v1    # "builder":Ljavax/xml/parsers/DocumentBuilder;
    .end local v3    # "document":Lorg/w3c/dom/Document;
    .end local v5    # "factory":Ljavax/xml/parsers/DocumentBuilderFactory;
    .end local v8    # "node":Lorg/w3c/dom/Node;
    .end local v10    # "rootElement":Lorg/w3c/dom/Element;
    :goto_1
    return-object v7

    .line 116
    .restart local v0    # "bis":Ljava/io/ByteArrayInputStream;
    .restart local v1    # "builder":Ljavax/xml/parsers/DocumentBuilder;
    .restart local v3    # "document":Lorg/w3c/dom/Document;
    .restart local v5    # "factory":Ljavax/xml/parsers/DocumentBuilderFactory;
    .restart local v8    # "node":Lorg/w3c/dom/Node;
    .restart local v10    # "rootElement":Lorg/w3c/dom/Element;
    :cond_0
    invoke-interface {v8}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v2

    .line 117
    .local v2, "childNodes":Lorg/w3c/dom/NodeList;
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v9

    .line 118
    .local v9, "numChildren":I
    const/4 v11, 0x0

    invoke-interface {v2, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    .line 119
    .local v6, "firstChild":Lorg/w3c/dom/Node;
    const/4 v11, 0x1

    if-ne v9, v11, :cond_1

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v11

    const/4 v12, 0x3

    if-ne v11, v12, :cond_1

    .line 120
    invoke-interface {v8}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v11, v12}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_1
    invoke-interface {v8}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v8

    goto :goto_0

    .line 126
    .end local v0    # "bis":Ljava/io/ByteArrayInputStream;
    .end local v1    # "builder":Ljavax/xml/parsers/DocumentBuilder;
    .end local v2    # "childNodes":Lorg/w3c/dom/NodeList;
    .end local v3    # "document":Lorg/w3c/dom/Document;
    .end local v5    # "factory":Ljavax/xml/parsers/DocumentBuilderFactory;
    .end local v6    # "firstChild":Lorg/w3c/dom/Node;
    .end local v8    # "node":Lorg/w3c/dom/Node;
    .end local v9    # "numChildren":I
    .end local v10    # "rootElement":Lorg/w3c/dom/Element;
    :catch_0
    move-exception v4

    .line 127
    .local v4, "e":Ljava/lang/Exception;
    sget-object v11, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v12, "Exception in parseContent."

    invoke-virtual {v11, v12}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private showProgress(Landroid/content/Context;I)V
    .locals 6
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "resID"    # I

    .prologue
    const/4 v3, 0x1

    .line 184
    new-instance v0, Lcom/cerience/reader/app/ServiceRequest$1;

    invoke-direct {v0, p0}, Lcom/cerience/reader/app/ServiceRequest$1;-><init>(Lcom/cerience/reader/app/ServiceRequest;)V

    iput-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    .line 205
    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 206
    new-instance v5, Lcom/cerience/reader/app/ServiceRequest$2;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/ServiceRequest$2;-><init>(Lcom/cerience/reader/app/ServiceRequest;)V

    move-object v0, p1

    move v4, v3

    .line 205
    invoke-static/range {v0 .. v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_progress:Landroid/app/ProgressDialog;

    .line 212
    return-void
.end method


# virtual methods
.method public register(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "firstName"    # Ljava/lang/String;
    .param p3, "lastName"    # Ljava/lang/String;
    .param p4, "email"    # Ljava/lang/String;

    .prologue
    .line 133
    iput-object p1, p0, Lcom/cerience/reader/app/ServiceRequest;->_ctx:Landroid/content/Context;

    .line 134
    const-string v0, "register"

    iput-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_request:Ljava/lang/String;

    .line 135
    iget-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_nvp:Ljava/util/Hashtable;

    const-string v1, "firstname"

    invoke-virtual {v0, v1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    iget-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_nvp:Ljava/util/Hashtable;

    const-string v1, "lastname"

    invoke-virtual {v0, v1, p3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    iget-object v0, p0, Lcom/cerience/reader/app/ServiceRequest;->_nvp:Ljava/util/Hashtable;

    const-string v1, "email"

    invoke-virtual {v0, v1, p4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    const v0, 0x7f04011a

    invoke-direct {p0, p1, v0}, Lcom/cerience/reader/app/ServiceRequest;->showProgress(Landroid/content/Context;I)V

    .line 139
    invoke-virtual {p0}, Lcom/cerience/reader/app/ServiceRequest;->start()V

    .line 140
    return-void
.end method

.method public run()V
    .locals 13

    .prologue
    const/4 v12, 0x0

    .line 144
    new-instance v10, Ljava/lang/StringBuilder;

    sget-object v11, Lcom/cerience/reader/app/ServiceRequest;->SERVICE_END_POINT:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, p0, Lcom/cerience/reader/app/ServiceRequest;->_request:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 145
    .local v9, "url":Ljava/lang/String;
    new-instance v7, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v7, v9}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 146
    .local v7, "post":Lorg/apache/http/client/methods/HttpPost;
    invoke-direct {p0}, Lcom/cerience/reader/app/ServiceRequest;->getPostEntity()Lorg/apache/http/client/entity/UrlEncodedFormEntity;

    move-result-object v10

    invoke-virtual {v7, v10}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 147
    new-instance v3, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v3}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    .line 148
    .local v3, "client":Lorg/apache/http/impl/client/DefaultHttpClient;
    const/4 v5, 0x0

    .line 149
    .local v5, "is":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 151
    .local v0, "bos":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    invoke-virtual {v3, v7}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v8

    .line 152
    .local v8, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v8}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v10

    invoke-interface {v10}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v5

    .line 153
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    .end local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .local v1, "bos":Ljava/io/ByteArrayOutputStream;
    const/16 v10, 0x100

    :try_start_1
    new-array v2, v10, [B

    .line 155
    .local v2, "buff":[B
    const/4 v6, 0x0

    .line 156
    .local v6, "len":I
    :goto_0
    invoke-virtual {v5, v2}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v10, -0x1

    if-ne v6, v10, :cond_5

    .line 159
    iget-boolean v10, p0, Lcom/cerience/reader/app/ServiceRequest;->_cancelled:Z

    if-nez v10, :cond_0

    .line 160
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/cerience/reader/app/ServiceRequest;->parseContent([B)Ljava/util/Hashtable;

    move-result-object v10

    iput-object v10, p0, Lcom/cerience/reader/app/ServiceRequest;->_response:Ljava/util/Hashtable;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 167
    :cond_0
    if-eqz v5, :cond_1

    .line 168
    :try_start_2
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 170
    :cond_1
    if-eqz v1, :cond_2

    .line 171
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 176
    :cond_2
    :goto_1
    iget-object v10, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    if-eqz v10, :cond_3

    .line 177
    iget-object v10, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    invoke-virtual {v10, v12}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_3
    move-object v0, v1

    .line 180
    .end local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "buff":[B
    .end local v6    # "len":I
    .end local v8    # "response":Lorg/apache/http/HttpResponse;
    .restart local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    :cond_4
    :goto_2
    return-void

    .line 157
    .end local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "buff":[B
    .restart local v6    # "len":I
    .restart local v8    # "response":Lorg/apache/http/HttpResponse;
    :cond_5
    const/4 v10, 0x0

    :try_start_3
    invoke-virtual {v1, v2, v10, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    .line 162
    .end local v2    # "buff":[B
    .end local v6    # "len":I
    :catch_0
    move-exception v4

    move-object v0, v1

    .line 163
    .end local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "response":Lorg/apache/http/HttpResponse;
    .restart local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .local v4, "e":Ljava/io/IOException;
    :goto_3
    :try_start_4
    sget-object v10, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v11, "IOException in ServiceRequest."

    invoke-virtual {v10, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 167
    if-eqz v5, :cond_6

    .line 168
    :try_start_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 170
    :cond_6
    if-eqz v0, :cond_7

    .line 171
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 176
    :cond_7
    :goto_4
    iget-object v10, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    if-eqz v10, :cond_4

    .line 177
    iget-object v10, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    invoke-virtual {v10, v12}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_2

    .line 164
    .end local v4    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v10

    .line 167
    :goto_5
    if-eqz v5, :cond_8

    .line 168
    :try_start_6
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 170
    :cond_8
    if-eqz v0, :cond_9

    .line 171
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    .line 176
    :cond_9
    :goto_6
    iget-object v11, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    if-eqz v11, :cond_a

    .line 177
    iget-object v11, p0, Lcom/cerience/reader/app/ServiceRequest;->_handler:Landroid/os/Handler;

    invoke-virtual {v11, v12}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 179
    :cond_a
    throw v10

    .line 173
    .end local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v2    # "buff":[B
    .restart local v6    # "len":I
    .restart local v8    # "response":Lorg/apache/http/HttpResponse;
    :catch_1
    move-exception v10

    goto :goto_1

    .end local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "buff":[B
    .end local v6    # "len":I
    .end local v8    # "response":Lorg/apache/http/HttpResponse;
    .restart local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    :catch_2
    move-exception v11

    goto :goto_6

    .line 164
    .end local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v8    # "response":Lorg/apache/http/HttpResponse;
    :catchall_1
    move-exception v10

    move-object v0, v1

    .end local v1    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v0    # "bos":Ljava/io/ByteArrayOutputStream;
    goto :goto_5

    .line 173
    .end local v8    # "response":Lorg/apache/http/HttpResponse;
    .restart local v4    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v10

    goto :goto_4

    .line 162
    .end local v4    # "e":Ljava/io/IOException;
    :catch_4
    move-exception v4

    goto :goto_3
.end method
