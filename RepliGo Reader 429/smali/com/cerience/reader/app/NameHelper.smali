.class public Lcom/cerience/reader/app/NameHelper;
.super Ljava/lang/Object;
.source "NameHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 14
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "uri"    # Landroid/net/Uri;

    .prologue
    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f04012f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 23
    .local v6, "attachmentName":Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 29
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v12, 0x0

    .line 31
    .local v12, "metadataCursor":Landroid/database/Cursor;
    const/4 v1, 0x1

    :try_start_0
    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 32
    const-string v3, "_display_name"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    .line 33
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    .line 31
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v12

    .line 34
    if-eqz v12, :cond_5

    .line 35
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 37
    const-string v1, "_display_name"

    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 36
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v8

    .line 38
    .local v8, "displayName":Ljava/lang/String;
    if-eqz v8, :cond_5

    .line 45
    if-eqz v12, :cond_0

    .line 46
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 74
    .end local v8    # "displayName":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object v8

    .line 42
    :catch_0
    move-exception v10

    .line 43
    .local v10, "e":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {v10}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    if-eqz v12, :cond_1

    .line 46
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 53
    .end local v10    # "e":Ljava/lang/Exception;
    :cond_1
    :goto_1
    :try_start_2
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v11

    .line 54
    .local v11, "encodedUri":Ljava/lang/String;
    const-string v1, "content://mail/"

    invoke-virtual {v11, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 55
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 56
    .local v7, "cur":Landroid/database/Cursor;
    if-eqz v7, :cond_3

    .line 57
    const-string v1, "_display_name"

    invoke-interface {v7, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 58
    .local v9, "displayNameIndex":I
    const/4 v1, -0x1

    if-eq v9, v1, :cond_2

    .line 59
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 60
    invoke-interface {v7, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 61
    .local v13, "value":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".pdf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 62
    move-object v6, v13

    .line 65
    .end local v13    # "value":Ljava/lang/String;
    :cond_2
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .end local v7    # "cur":Landroid/database/Cursor;
    .end local v9    # "displayNameIndex":I
    .end local v11    # "encodedUri":Ljava/lang/String;
    :cond_3
    :goto_2
    move-object v8, v6

    .line 74
    goto :goto_0

    .line 44
    :catchall_0
    move-exception v1

    .line 45
    if-eqz v12, :cond_4

    .line 46
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 48
    :cond_4
    throw v1

    .line 45
    :cond_5
    if-eqz v12, :cond_1

    .line 46
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    goto :goto_1

    .line 67
    .restart local v11    # "encodedUri":Ljava/lang/String;
    :cond_6
    :try_start_3
    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".pdf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 68
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-result-object v6

    goto :goto_2

    .line 70
    .end local v11    # "encodedUri":Ljava/lang/String;
    :catch_1
    move-exception v1

    goto :goto_2
.end method
