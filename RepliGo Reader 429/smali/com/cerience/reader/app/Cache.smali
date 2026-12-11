.class public Lcom/cerience/reader/app/Cache;
.super Ljava/lang/Object;
.source "Cache.java"


# static fields
.field private static final EXT_METADATA:Ljava/lang/String; = ".xmd"

.field private static final EXT_TEMP:Ljava/lang/String; = ".tmp"

.field private static final FILE_LIST:Ljava/lang/String; = "files.xfl"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;
    .locals 25
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/io/File;

    .prologue
    .line 25
    const-class v24, Lcom/cerience/reader/app/Cache;

    monitor-enter v24

    :try_start_0
    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .local v20, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/FileItem;>;"
    invoke-static/range {p1 .. p1}, Lcom/cerience/reader/app/Cache;->getListFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v21

    .line 27
    .local v21, "listFile":Ljava/io/File;
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->exists()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v11

    if-eqz v11, :cond_2

    .line 29
    :try_start_1
    new-instance v23, Ljava/io/FileReader;

    move-object/from16 v0, v23

    move-object/from16 v1, v21

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 30
    .local v23, "reader":Ljava/io/FileReader;
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v22

    .line 31
    .local v22, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface/range {v22 .. v23}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 32
    invoke-interface/range {v22 .. v22}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v19

    .line 33
    .local v19, "eventType":I
    :goto_0
    const/4 v11, 0x1

    move/from16 v0, v19

    if-ne v0, v11, :cond_0

    .line 50
    invoke-virtual/range {v23 .. v23}, Ljava/io/FileReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 61
    .end local v19    # "eventType":I
    .end local v22    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v23    # "reader":Ljava/io/FileReader;
    :goto_1
    :try_start_2
    invoke-virtual/range {v20 .. v20}, Ljava/util/ArrayList;->size()I

    move-result v11

    new-array v11, v11, [Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, v20

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Lcom/cerience/reader/app/FileItem;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v24

    return-object v11

    .line 34
    .restart local v19    # "eventType":I
    .restart local v22    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v23    # "reader":Ljava/io/FileReader;
    :cond_0
    const/4 v11, 0x2

    move/from16 v0, v19

    if-ne v0, v11, :cond_1

    .line 35
    :try_start_3
    invoke-interface/range {v22 .. v22}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "file"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result v11

    if-eqz v11, :cond_1

    .line 37
    :try_start_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ""

    const-string v13, "name"

    move-object/from16 v0, v22

    invoke-interface {v0, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 38
    .local v3, "path":Ljava/lang/String;
    const-string v11, ""

    const-string v12, "lastModified"

    move-object/from16 v0, v22

    invoke-interface {v0, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 39
    .local v4, "lastModified":J
    const-string v11, ""

    const-string v12, "size"

    move-object/from16 v0, v22

    invoke-interface {v0, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 40
    .local v6, "size":J
    const-string v11, ""

    const-string v12, "type"

    move-object/from16 v0, v22

    invoke-interface {v0, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 41
    .local v8, "type":I
    const-string v11, ""

    const-string v12, "id"

    move-object/from16 v0, v22

    invoke-interface {v0, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 42
    .local v9, "id":Ljava/lang/String;
    const-string v11, ""

    const-string v12, "url"

    move-object/from16 v0, v22

    invoke-interface {v0, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 43
    .local v10, "url":Ljava/lang/String;
    new-instance v2, Lcom/cerience/reader/app/FileItem;

    invoke-direct/range {v2 .. v10}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V

    .line 44
    .local v2, "fileItem":Lcom/cerience/reader/app/FileItem;
    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 48
    .end local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v3    # "path":Ljava/lang/String;
    .end local v4    # "lastModified":J
    .end local v6    # "size":J
    .end local v8    # "type":I
    .end local v9    # "id":Ljava/lang/String;
    .end local v10    # "url":Ljava/lang/String;
    :cond_1
    :goto_2
    :try_start_5
    invoke-interface/range {v22 .. v22}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-result v19

    goto/16 :goto_0

    .line 51
    .end local v19    # "eventType":I
    .end local v22    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v23    # "reader":Ljava/io/FileReader;
    :catch_0
    move-exception v18

    .line 52
    .local v18, "e":Ljava/lang/Exception;
    :try_start_6
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_1

    .line 25
    .end local v18    # "e":Ljava/lang/Exception;
    .end local v20    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/FileItem;>;"
    .end local v21    # "listFile":Ljava/io/File;
    :catchall_0
    move-exception v11

    monitor-exit v24

    throw v11

    .line 57
    .restart local v20    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/FileItem;>;"
    .restart local v21    # "listFile":Ljava/io/File;
    :cond_2
    :try_start_7
    new-instance v2, Lcom/cerience/reader/app/FileItem;

    const v11, 0x7f0400ea

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 58
    const-wide/16 v13, -0x1

    const-wide/16 v15, -0x1

    const/16 v17, 0x3

    move-object v11, v2

    .line 57
    invoke-direct/range {v11 .. v17}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 59
    .restart local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto/16 :goto_1

    .line 45
    .end local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .restart local v19    # "eventType":I
    .restart local v22    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v23    # "reader":Ljava/io/FileReader;
    :catch_1
    move-exception v11

    goto :goto_2
.end method

.method public static declared-synchronized getFileListHash(Ljava/io/File;)Ljava/lang/String;
    .locals 8
    .param p0, "dir"    # Ljava/io/File;

    .prologue
    .line 65
    const-class v6, Lcom/cerience/reader/app/Cache;

    monitor-enter v6

    const/4 v1, 0x0

    .line 66
    .local v1, "hash":Ljava/lang/String;
    :try_start_0
    invoke-static {p0}, Lcom/cerience/reader/app/Cache;->getListFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 67
    .local v2, "listFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v5

    if-eqz v5, :cond_0

    .line 69
    :try_start_1
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 70
    .local v4, "reader":Ljava/io/FileReader;
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 71
    .local v3, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 72
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    .line 73
    .local v0, "eventType":I
    :goto_0
    const/4 v5, 0x1

    if-ne v0, v5, :cond_1

    .line 82
    :goto_1
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    .end local v0    # "eventType":I
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "reader":Ljava/io/FileReader;
    :cond_0
    :goto_2
    monitor-exit v6

    return-object v1

    .line 74
    .restart local v0    # "eventType":I
    .restart local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v4    # "reader":Ljava/io/FileReader;
    :cond_1
    const/4 v5, 0x2

    if-ne v0, v5, :cond_2

    .line 75
    :try_start_2
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v7, "metadata"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 76
    const-string v5, ""

    const-string v7, "hash"

    invoke-interface {v3, v5, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 77
    goto :goto_1

    .line 80
    :cond_2
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v0

    goto :goto_0

    .line 65
    .end local v0    # "eventType":I
    .end local v2    # "listFile":Ljava/io/File;
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "reader":Ljava/io/FileReader;
    :catchall_0
    move-exception v5

    monitor-exit v6

    throw v5

    .line 83
    .restart local v2    # "listFile":Ljava/io/File;
    :catch_0
    move-exception v5

    goto :goto_2
.end method

.method public static declared-synchronized getFileListId(Ljava/io/File;)Ljava/lang/String;
    .locals 8
    .param p0, "dir"    # Ljava/io/File;

    .prologue
    .line 90
    const-class v6, Lcom/cerience/reader/app/Cache;

    monitor-enter v6

    const/4 v1, 0x0

    .line 91
    .local v1, "id":Ljava/lang/String;
    :try_start_0
    invoke-static {p0}, Lcom/cerience/reader/app/Cache;->getListFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 92
    .local v2, "listFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v5

    if-eqz v5, :cond_0

    .line 94
    :try_start_1
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 95
    .local v4, "reader":Ljava/io/FileReader;
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 96
    .local v3, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 97
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    .line 98
    .local v0, "eventType":I
    :goto_0
    const/4 v5, 0x1

    if-ne v0, v5, :cond_1

    .line 107
    :goto_1
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 111
    .end local v0    # "eventType":I
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "reader":Ljava/io/FileReader;
    :cond_0
    :goto_2
    monitor-exit v6

    return-object v1

    .line 99
    .restart local v0    # "eventType":I
    .restart local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v4    # "reader":Ljava/io/FileReader;
    :cond_1
    const/4 v5, 0x2

    if-ne v0, v5, :cond_2

    .line 100
    :try_start_2
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v7, "metadata"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 101
    const-string v5, ""

    const-string v7, "id"

    invoke-interface {v3, v5, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 102
    goto :goto_1

    .line 105
    :cond_2
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v0

    goto :goto_0

    .line 90
    .end local v0    # "eventType":I
    .end local v2    # "listFile":Ljava/io/File;
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "reader":Ljava/io/FileReader;
    :catchall_0
    move-exception v5

    monitor-exit v6

    throw v5

    .line 108
    .restart local v2    # "listFile":Ljava/io/File;
    :catch_0
    move-exception v5

    goto :goto_2
.end method

.method public static declared-synchronized getFiles(Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 7
    .param p0, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 115
    .local p1, "cacheFiles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    const-class v3, Lcom/cerience/reader/app/Cache;

    monitor-enter v3

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 116
    .local v1, "list":[Ljava/io/File;
    if-eqz v1, :cond_0

    .line 117
    array-length v4, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v4, :cond_1

    .line 125
    :cond_0
    monitor-exit v3

    return-void

    .line 117
    :cond_1
    :try_start_1
    aget-object v0, v1, v2

    .line 118
    .local v0, "cacheFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 119
    invoke-static {v0, p1}, Lcom/cerience/reader/app/Cache;->getFiles(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 117
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 120
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".pdf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 121
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 115
    .end local v0    # "cacheFile":Ljava/io/File;
    .end local v1    # "list":[Ljava/io/File;
    :catchall_0
    move-exception v2

    monitor-exit v3

    throw v2
.end method

.method public static declared-synchronized getListFile(Ljava/io/File;)Ljava/io/File;
    .locals 4
    .param p0, "dir"    # Ljava/io/File;

    .prologue
    .line 128
    const-class v1, Lcom/cerience/reader/app/Cache;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "files.xfl"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized getMetadata(Ljava/io/File;)Ljava/util/Hashtable;
    .locals 10
    .param p0, "cacheFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 132
    const-class v8, Lcom/cerience/reader/app/Cache;

    monitor-enter v8

    :try_start_0
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    .line 133
    .local v4, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p0}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 134
    .local v3, "metaFile":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v7

    if-eqz v7, :cond_1

    .line 136
    :try_start_1
    new-instance v6, Ljava/io/FileReader;

    invoke-direct {v6, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 137
    .local v6, "reader":Ljava/io/FileReader;
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v5

    .line 138
    .local v5, "parser":Lorg/xmlpull/v1/XmlPullParser;
    invoke-interface {v5, v6}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 139
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    .line 140
    .local v1, "eventType":I
    :goto_0
    const/4 v7, 0x1

    if-ne v1, v7, :cond_2

    .line 152
    :cond_0
    invoke-virtual {v6}, Ljava/io/FileReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    .end local v1    # "eventType":I
    .end local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v6    # "reader":Ljava/io/FileReader;
    :cond_1
    :goto_1
    monitor-exit v8

    return-object v4

    .line 141
    .restart local v1    # "eventType":I
    .restart local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local v6    # "reader":Ljava/io/FileReader;
    :cond_2
    const/4 v7, 0x2

    if-ne v1, v7, :cond_3

    .line 142
    :try_start_2
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v9, "metadata"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 143
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    .line 144
    .local v0, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    if-ge v2, v0, :cond_0

    .line 145
    invoke-interface {v5, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 150
    .end local v0    # "count":I
    .end local v2    # "i":I
    :cond_3
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v1

    goto :goto_0

    .line 132
    .end local v1    # "eventType":I
    .end local v3    # "metaFile":Ljava/io/File;
    .end local v4    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v5    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v6    # "reader":Ljava/io/FileReader;
    :catchall_0
    move-exception v7

    monitor-exit v8

    throw v7

    .line 153
    .restart local v3    # "metaFile":Ljava/io/File;
    .restart local v4    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    :catch_0
    move-exception v7

    goto :goto_1
.end method

.method public static declared-synchronized getMetadataFile(Ljava/io/File;)Ljava/io/File;
    .locals 7
    .param p0, "cacheFile"    # Ljava/io/File;

    .prologue
    .line 160
    const-class v1, Lcom/cerience/reader/app/Cache;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".xmd"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized getMetadataValue(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "cacheFile"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 164
    const-class v2, Lcom/cerience/reader/app/Cache;

    monitor-enter v2

    :try_start_0
    invoke-static {p0}, Lcom/cerience/reader/app/Cache;->getMetadata(Ljava/io/File;)Ljava/util/Hashtable;

    move-result-object v0

    .line 165
    .local v0, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return-object v1

    .line 164
    .end local v0    # "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_0
    move-exception v1

    monitor-exit v2

    throw v1
.end method

.method public static declared-synchronized getNextModifiedFileItem(Landroid/content/Context;Ljava/io/File;)Lcom/cerience/reader/app/FileItem;
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/io/File;

    .prologue
    .line 169
    const-class v4, Lcom/cerience/reader/app/Cache;

    monitor-enter v4

    const/4 v2, 0x0

    .line 170
    .local v2, "nextSyncFileItem":Lcom/cerience/reader/app/FileItem;
    :try_start_0
    invoke-static {p0, p1}, Lcom/cerience/reader/app/Cache;->getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 171
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    array-length v5, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v5, :cond_1

    .line 184
    :cond_0
    monitor-exit v4

    return-object v2

    .line 171
    :cond_1
    :try_start_1
    aget-object v0, v1, v3

    .line 172
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 173
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/cerience/reader/app/Cache;->getNextModifiedFileItem(Landroid/content/Context;Ljava/io/File;)Lcom/cerience/reader/app/FileItem;

    move-result-object v2

    .line 180
    :cond_2
    :goto_1
    if-nez v2, :cond_0

    .line 171
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 174
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 175
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Lcom/cerience/reader/app/Cache;->isModified(Ljava/io/File;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v6

    if-eqz v6, :cond_2

    .line 177
    move-object v2, v0

    goto :goto_1

    .line 169
    .end local v0    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v1    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :catchall_0
    move-exception v3

    monitor-exit v4

    throw v3
.end method

.method public static declared-synchronized getParentFileId(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/io/File;

    .prologue
    .line 189
    const-class v3, Lcom/cerience/reader/app/Cache;

    monitor-enter v3

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/cerience/reader/app/Cache;->getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 190
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    array-length v4, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v4, :cond_0

    .line 195
    const/4 v2, 0x0

    :goto_1
    monitor-exit v3

    return-object v2

    .line 190
    :cond_0
    :try_start_1
    aget-object v0, v1, v2

    .line 191
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 192
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v2

    goto :goto_1

    .line 190
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 189
    .end local v0    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v1    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :catchall_0
    move-exception v2

    monitor-exit v3

    throw v2
.end method

.method public static declared-synchronized getTempFile(Ljava/io/File;)Ljava/io/File;
    .locals 7
    .param p0, "cacheFile"    # Ljava/io/File;

    .prologue
    .line 199
    const-class v1, Lcom/cerience/reader/app/Cache;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2e

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized isModified(Ljava/io/File;)Z
    .locals 7
    .param p0, "cacheFile"    # Ljava/io/File;

    .prologue
    const/4 v1, 0x0

    .line 207
    const-class v2, Lcom/cerience/reader/app/Cache;

    monitor-enter v2

    :try_start_0
    const-string v3, "lastSize"

    invoke-static {p0, v3}, Lcom/cerience/reader/app/Cache;->getMetadataValue(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 208
    .local v0, "value":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 210
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-wide v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    const/4 v1, 0x1

    .line 213
    :cond_0
    :goto_0
    monitor-exit v2

    return v1

    .line 207
    .end local v0    # "value":Ljava/lang/String;
    :catchall_0
    move-exception v1

    monitor-exit v2

    throw v1

    .line 211
    .restart local v0    # "value":Ljava/lang/String;
    :catch_0
    move-exception v3

    goto :goto_0
.end method

.method public static declared-synchronized prune(Landroid/content/Context;J)J
    .locals 19
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "cacheNeeded"    # J

    .prologue
    .line 260
    const-class v14, Lcom/cerience/reader/app/Cache;

    monitor-enter v14

    :try_start_0
    const-string v13, "cloud"

    move-object/from16 v0, p0

    invoke-static {v0, v13}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 261
    .local v9, "cloudPath":Ljava/lang/String;
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 262
    .local v11, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v13, v11}, Lcom/cerience/reader/app/Cache;->getFiles(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 263
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v13

    new-array v13, v13, [Ljava/io/File;

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/io/File;

    .line 266
    .local v2, "cacheFiles":[Ljava/io/File;
    const-wide/16 v7, 0x0

    .line 267
    .local v7, "cacheUsed":J
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_0
    array-length v13, v2

    if-lt v10, v13, :cond_1

    .line 278
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getCacheSize(Landroid/content/Context;)J

    move-result-wide v5

    .line 279
    .local v5, "cacheSize":J
    const-wide/16 v15, -0x1

    cmp-long v13, p1, v15

    if-nez v13, :cond_3

    .line 281
    move-wide v3, v7

    .line 291
    .local v3, "cacheOver":J
    :goto_1
    const-wide/16 v15, 0x0

    cmp-long v13, v3, v15

    if-lez v13, :cond_0

    .line 293
    new-instance v13, Lcom/cerience/reader/app/Cache$1;

    invoke-direct {v13}, Lcom/cerience/reader/app/Cache$1;-><init>()V

    invoke-static {v2, v13}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 316
    const/4 v10, 0x0

    :goto_2
    array-length v13, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v10, v13, :cond_4

    .line 335
    :cond_0
    monitor-exit v14

    return-wide v7

    .line 268
    .end local v3    # "cacheOver":J
    .end local v5    # "cacheSize":J
    :cond_1
    :try_start_1
    aget-object v1, v2, v10

    .line 269
    .local v1, "cacheFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v15

    add-long/2addr v7, v15

    .line 270
    invoke-static {v1}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v12

    .line 271
    .local v12, "metaFile":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_2

    .line 272
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v15

    add-long/2addr v7, v15

    .line 267
    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 283
    .end local v1    # "cacheFile":Ljava/io/File;
    .end local v12    # "metaFile":Ljava/io/File;
    .restart local v5    # "cacheSize":J
    :cond_3
    const-wide/16 v15, 0x0

    add-long v17, v7, p1

    sub-long v17, v17, v5

    invoke-static/range {v15 .. v18}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .restart local v3    # "cacheOver":J
    goto :goto_1

    .line 317
    :cond_4
    aget-object v1, v2, v10

    .line 318
    .restart local v1    # "cacheFile":Ljava/io/File;
    invoke-static {v1}, Lcom/cerience/reader/app/Cache;->isModified(Ljava/io/File;)Z

    move-result v13

    if-nez v13, :cond_6

    .line 320
    invoke-static {v1}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v12

    .line 321
    .restart local v12    # "metaFile":Ljava/io/File;
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_5

    .line 322
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v15

    sub-long/2addr v3, v15

    .line 323
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v15

    sub-long/2addr v7, v15

    .line 324
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 326
    :cond_5
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v15

    sub-long/2addr v3, v15

    .line 327
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v15

    sub-long/2addr v7, v15

    .line 328
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 330
    .end local v12    # "metaFile":Ljava/io/File;
    :cond_6
    const-wide/16 v15, 0x0

    cmp-long v13, v3, v15

    if-lez v13, :cond_0

    .line 316
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 260
    .end local v1    # "cacheFile":Ljava/io/File;
    .end local v2    # "cacheFiles":[Ljava/io/File;
    .end local v3    # "cacheOver":J
    .end local v5    # "cacheSize":J
    .end local v7    # "cacheUsed":J
    .end local v9    # "cloudPath":Ljava/lang/String;
    .end local v10    # "i":I
    .end local v11    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    :catchall_0
    move-exception v13

    monitor-exit v14

    throw v13
.end method

.method public static declared-synchronized prune(Landroid/content/Context;Ljava/io/File;[Lcom/cerience/reader/app/FileItem;)V
    .locals 11
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 223
    const-class v7, Lcom/cerience/reader/app/Cache;

    monitor-enter v7

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 224
    .local v4, "list":[Ljava/io/File;
    if-eqz v4, :cond_0

    .line 225
    array-length v8, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    :goto_0
    if-lt v6, v8, :cond_1

    .line 250
    :cond_0
    monitor-exit v7

    return-void

    .line 225
    :cond_1
    :try_start_1
    aget-object v0, v4, v6

    .line 226
    .local v0, "cacheFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-nez v9, :cond_2

    .line 227
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v10, ".pdf"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 230
    :cond_2
    const/4 v2, 0x0

    .line 231
    .local v2, "found":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    array-length v9, p2

    if-lt v3, v9, :cond_4

    .line 238
    :goto_2
    if-nez v2, :cond_3

    .line 239
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_6

    .line 240
    invoke-static {v0}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 225
    .end local v2    # "found":Z
    .end local v3    # "i":I
    :cond_3
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 232
    .restart local v2    # "found":Z
    .restart local v3    # "i":I
    :cond_4
    aget-object v1, p2, v3

    .line 233
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isUp()Z

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v1, p0}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 234
    const/4 v2, 0x1

    .line 235
    goto :goto_2

    .line 231
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 242
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_6
    invoke-static {v0}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 243
    .local v5, "metaFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 244
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 223
    .end local v0    # "cacheFile":Ljava/io/File;
    .end local v2    # "found":Z
    .end local v3    # "i":I
    .end local v4    # "list":[Ljava/io/File;
    .end local v5    # "metaFile":Ljava/io/File;
    :catchall_0
    move-exception v6

    monitor-exit v7

    throw v6
.end method

.method public static declared-synchronized storeFileList(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;)V
    .locals 14
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "hash"    # Ljava/lang/String;
    .param p3, "id"    # Ljava/lang/String;
    .param p4, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 339
    const-class v10, Lcom/cerience/reader/app/Cache;

    monitor-enter v10

    :try_start_0
    invoke-static {p1}, Lcom/cerience/reader/app/Cache;->getListFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 340
    .local v5, "listFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 342
    :try_start_1
    new-instance v8, Ljava/io/FileWriter;

    invoke-direct {v8, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 343
    .local v8, "writer":Ljava/io/FileWriter;
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v6

    .line 344
    .local v6, "serializer":Lorg/xmlpull/v1/XmlSerializer;
    invoke-interface {v6, v8}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 345
    const-string v9, "UTF-8"

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 347
    :try_start_2
    const-string v9, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v11, 0x1

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 349
    :goto_0
    :try_start_3
    const-string v9, ""

    const-string v11, "files"

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 350
    if-nez p2, :cond_0

    if-eqz p3, :cond_3

    .line 351
    :cond_0
    const-string v9, ""

    const-string v11, "metadata"

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 352
    if-eqz p2, :cond_1

    .line 353
    const-string v9, ""

    const-string v11, "hash"

    move-object/from16 v0, p2

    invoke-interface {v6, v9, v11, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 355
    :cond_1
    if-eqz p3, :cond_2

    .line 356
    const-string v9, ""

    const-string v11, "id"

    move-object/from16 v0, p3

    invoke-interface {v6, v9, v11, v0}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 358
    :cond_2
    const-string v9, ""

    const-string v11, "metadata"

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 360
    :cond_3
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    move-object/from16 v0, p4

    array-length v9, v0

    if-lt v4, v9, :cond_4

    .line 377
    const-string v9, ""

    const-string v11, "files"

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 378
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 379
    invoke-virtual {v8}, Ljava/io/FileWriter;->flush()V

    .line 380
    invoke-virtual {v8}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 384
    .end local v4    # "i":I
    .end local v6    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .end local v8    # "writer":Ljava/io/FileWriter;
    :goto_2
    monitor-exit v10

    return-void

    .line 361
    .restart local v4    # "i":I
    .restart local v6    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .restart local v8    # "writer":Ljava/io/FileWriter;
    :cond_4
    :try_start_4
    aget-object v3, p4, v4

    .line 362
    .local v3, "fileItem":Lcom/cerience/reader/app/FileItem;
    const-string v9, ""

    const-string v11, "file"

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 363
    const-string v9, ""

    const-string v11, "name"

    const/4 v12, 0x0

    invoke-virtual {v3, v12}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v6, v9, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 364
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getId()Ljava/lang/String;

    move-result-object v2

    .line 365
    .local v2, "fileId":Ljava/lang/String;
    if-eqz v2, :cond_5

    .line 366
    const-string v9, ""

    const-string v11, "id"

    invoke-interface {v6, v9, v11, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 368
    :cond_5
    const-string v9, ""

    const-string v11, "lastModified"

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getLastModified()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v6, v9, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 369
    const-string v9, ""

    const-string v11, "size"

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getSize()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v6, v9, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 370
    const-string v9, ""

    const-string v11, "type"

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getType()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v6, v9, v11, v12}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 371
    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getUrl()Ljava/lang/String;

    move-result-object v7

    .line 372
    .local v7, "url":Ljava/lang/String;
    if-eqz v7, :cond_6

    .line 373
    const-string v9, ""

    const-string v11, "url"

    invoke-interface {v6, v9, v11, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 375
    :cond_6
    const-string v9, ""

    const-string v11, "file"

    invoke-interface {v6, v9, v11}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 360
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 381
    .end local v2    # "fileId":Ljava/lang/String;
    .end local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v4    # "i":I
    .end local v6    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .end local v7    # "url":Ljava/lang/String;
    .end local v8    # "writer":Ljava/io/FileWriter;
    :catch_0
    move-exception v1

    .line 382
    .local v1, "e":Ljava/lang/Exception;
    :try_start_5
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    .line 339
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v5    # "listFile":Ljava/io/File;
    :catchall_0
    move-exception v9

    monitor-exit v10

    throw v9

    .line 348
    .restart local v5    # "listFile":Ljava/io/File;
    .restart local v6    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .restart local v8    # "writer":Ljava/io/FileWriter;
    :catch_1
    move-exception v9

    goto/16 :goto_0
.end method

.method public static declared-synchronized storeMetadata(Ljava/io/File;Ljava/util/Hashtable;)V
    .locals 10
    .param p0, "cacheFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 387
    .local p1, "metadata":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    const-class v8, Lcom/cerience/reader/app/Cache;

    monitor-enter v8

    :try_start_0
    invoke-static {p0}, Lcom/cerience/reader/app/Cache;->getMetadataFile(Ljava/io/File;)Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v2

    .line 389
    .local v2, "metaFile":Ljava/io/File;
    :try_start_1
    new-instance v6, Ljava/io/FileWriter;

    invoke-direct {v6, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 390
    .local v6, "writer":Ljava/io/FileWriter;
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v4

    .line 391
    .local v4, "serializer":Lorg/xmlpull/v1/XmlSerializer;
    invoke-interface {v4, v6}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 392
    const-string v7, "UTF-8"

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v4, v7, v9}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 394
    :try_start_2
    const-string v7, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v9, 0x1

    invoke-interface {v4, v7, v9}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 396
    :goto_0
    :try_start_3
    const-string v7, ""

    const-string v9, "metadata"

    invoke-interface {v4, v7, v9}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 397
    invoke-virtual {p1}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :goto_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-nez v7, :cond_0

    .line 402
    const-string v7, ""

    const-string v9, "metadata"

    invoke-interface {v4, v7, v9}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 403
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 404
    invoke-virtual {v6}, Ljava/io/FileWriter;->flush()V

    .line 405
    invoke-virtual {v6}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 409
    .end local v1    # "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    .end local v4    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .end local v6    # "writer":Ljava/io/FileWriter;
    :goto_2
    monitor-exit v8

    return-void

    .line 398
    .restart local v1    # "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    .restart local v4    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .restart local v6    # "writer":Ljava/io/FileWriter;
    :cond_0
    :try_start_4
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 399
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {p1, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 400
    .local v5, "value":Ljava/lang/String;
    const-string v7, ""

    invoke-interface {v4, v7, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 406
    .end local v1    # "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .end local v5    # "value":Ljava/lang/String;
    .end local v6    # "writer":Ljava/io/FileWriter;
    :catch_0
    move-exception v0

    .line 407
    .local v0, "e":Ljava/lang/Exception;
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    .line 387
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "metaFile":Ljava/io/File;
    :catchall_0
    move-exception v7

    monitor-exit v8

    throw v7

    .line 395
    .restart local v2    # "metaFile":Ljava/io/File;
    .restart local v4    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    .restart local v6    # "writer":Ljava/io/FileWriter;
    :catch_1
    move-exception v7

    goto :goto_0
.end method
