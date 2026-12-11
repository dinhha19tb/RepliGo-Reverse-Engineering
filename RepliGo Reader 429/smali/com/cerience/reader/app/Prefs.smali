.class public Lcom/cerience/reader/app/Prefs;
.super Ljava/lang/Object;
.source "Prefs.java"


# static fields
.field private static final KEY_ACCEPTED_LICENSE:Ljava/lang/String; = "cer_accepted_license"

.field public static final KEY_ACCOUNT_PREFIX:Ljava/lang/String; = "cer_account_"

.field private static final KEY_APP_VERSION_NAME:Ljava/lang/String; = "cer_app_version_name"

.field public static final KEY_AUTHOR:Ljava/lang/String; = "cer_author"

.field public static final KEY_AUTO_SAVE:Ljava/lang/String; = "cer_auto_save"

.field public static final KEY_BACK_COLOR:Ljava/lang/String; = "cer_back_color"

.field public static final KEY_BOOKMARK_INFO_PREFIX:Ljava/lang/String; = "cer_bookmark_info_"

.field private static final KEY_BRIGHTNESS:Ljava/lang/String; = "cer_brightness"

.field public static final KEY_CACHE_SIZE:Ljava/lang/String; = "cer_cache_size"

.field public static final KEY_COMMENTING_TOOLS:Ljava/lang/String; = "cer_commenting_tools"

.field public static final KEY_CONFIRM_BEFORE_DELETING_COMMENTS:Ljava/lang/String; = "cer_confirm_before_deleting_comments"

.field private static final KEY_CROSS_OUT_COLOR:Ljava/lang/String; = "cer_cross_out_color"

.field private static final KEY_CURRENT_CLOUD_DIRECTORY:Ljava/lang/String; = "cer_current_cloud_directory"

.field private static final KEY_CURRENT_DEVICE_DIRECTORY:Ljava/lang/String; = "cer_current_device_directory"

.field private static final KEY_DRAWING_COLOR:Ljava/lang/String; = "cer_drawing_color"

.field private static final KEY_DRAWING_FILL_COLOR:Ljava/lang/String; = "cer_drawing_fill_color"

.field private static final KEY_DRAWING_WIDTH:Ljava/lang/String; = "cer_drawing_width"

.field private static final KEY_FILE_VIEW_LAYOUT:Ljava/lang/String; = "cer_file_view_layout"

.field public static final KEY_FORE_COLOR:Ljava/lang/String; = "cer_fore_color"

.field private static final KEY_FREEHAND_COLOR:Ljava/lang/String; = "cer_freehand_color"

.field private static final KEY_FREEHAND_WIDTH:Ljava/lang/String; = "cer_freehand_width"

.field private static final KEY_HIGHLIGHT_COLOR:Ljava/lang/String; = "cer_highlight_color"

.field public static final KEY_KEEP_SCREEN_ON:Ljava/lang/String; = "cer_keep_screen_on"

.field private static final KEY_NUM_BOOKMARKS:Ljava/lang/String; = "cer_num_bookmarks"

.field private static final KEY_NUM_RECENT_DOCS:Ljava/lang/String; = "cer_num_recent_docs"

.field public static final KEY_PAGE_NAVIGATION:Ljava/lang/String; = "cer_page_navigation"

.field public static final KEY_READ_ALOUD_LANG:Ljava/lang/String; = "cer_read_aloud_lang"

.field public static final KEY_RECENT_DOC_INFO_PREFIX:Ljava/lang/String; = "cer_recent_doc_info_"

.field private static final KEY_RECENT_FIND_INFO:Ljava/lang/String; = "cer_recent_find_info"

.field public static final KEY_SHOW_COMMENTING_TOOLS:Ljava/lang/String; = "cer_show_commenting_tools"

.field public static final KEY_SHOW_STATUS_BAR:Ljava/lang/String; = "cer_show_status_bar"

.field public static final KEY_SHOW_TOOLBARS:Ljava/lang/String; = "cer_show_toolbars"

.field private static final KEY_STICKY_NOTE_COLOR:Ljava/lang/String; = "cer_sticky_note_color"

.field private static final KEY_TEXT_BOX_BORDER_WIDTH:Ljava/lang/String; = "cer_text_box_border_width"

.field private static final KEY_TEXT_BOX_COLOR:Ljava/lang/String; = "cer_text_box_text_color"

.field private static final KEY_TEXT_BOX_FILL_COLOR:Ljava/lang/String; = "cer_text_box_fill_color"

.field private static final KEY_TEXT_BOX_FONT_SIZE:Ljava/lang/String; = "cer_text_box_font_size"

.field private static final KEY_TOOLBAR_PINNED:Ljava/lang/String; = "cer_toolbar_pinned"

.field private static final KEY_TRIAL_START_TIME:Ljava/lang/String; = "cer_trial_start_time"

.field private static final KEY_TRIAL_VERSION_CODE:Ljava/lang/String; = "cer_trial_verson_code"

.field private static final KEY_TRIAL_WARN_TIME:Ljava/lang/String; = "cer_trial_warn_time"

.field private static final KEY_UNDERLINE_COLOR:Ljava/lang/String; = "cer_underline_color"

.field private static final KEY_VERIFIED_LICENSE:Ljava/lang/String; = "cer_verified_license"

.field public static final KEY_VOLUME_KEY_NAVIGATION:Ljava/lang/String; = "cer_volume_key_navigation"

.field public static final MIN_BRIGHTNESS_VAL:I = 0x19

.field public static final PREFS_FILE_NAME:Ljava/lang/String; = "com.cerience.reader.app_preferences"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAcceptedLicense(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 112
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_accepted_license"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getAppVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 116
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_app_version_name"

    const-string v2, "0.0.0"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAuthor(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 355
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_author"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAutoSave(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 120
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_auto_save"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getBackColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 165
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_back_color"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getBrightness(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 172
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_brightness"

    const/16 v2, -0x73

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getCacheSize(Landroid/content/Context;)J
    .locals 12
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v10, 0x0

    .line 176
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v9, "cer_cache_size"

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 177
    .local v7, "value":Ljava/lang/String;
    if-nez v7, :cond_1

    .line 178
    const-string v7, "26214400"

    .line 182
    const/4 v8, 0x0

    :try_start_0
    invoke-static {p0, v8}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 183
    .local v0, "cachePath":Ljava/lang/String;
    new-instance v6, Landroid/os/StatFs;

    invoke-direct {v6, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 184
    .local v6, "stats":Landroid/os/StatFs;
    invoke-virtual {v6}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v6}, Landroid/os/StatFs;->getBlockSize()I

    move-result v10

    int-to-long v10, v10

    mul-long v4, v8, v10

    .line 188
    .local v4, "spaceAvailable":J
    const-wide/16 v8, 0x2

    div-long v2, v4, v8

    .line 189
    .local v2, "reasonableSize":J
    const-wide/32 v8, 0x6400000

    cmp-long v8, v2, v8

    if-lez v8, :cond_2

    .line 190
    const-string v7, "104857600"
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    :cond_0
    :goto_0
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v9, "cer_cache_size"

    invoke-interface {v8, v9, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 200
    .end local v0    # "cachePath":Ljava/lang/String;
    .end local v2    # "reasonableSize":J
    .end local v4    # "spaceAvailable":J
    .end local v6    # "stats":Landroid/os/StatFs;
    :cond_1
    :goto_1
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    return-wide v8

    .line 191
    .restart local v0    # "cachePath":Ljava/lang/String;
    .restart local v2    # "reasonableSize":J
    .restart local v4    # "spaceAvailable":J
    .restart local v6    # "stats":Landroid/os/StatFs;
    :cond_2
    const-wide/32 v8, 0x3200000

    cmp-long v8, v2, v8

    if-lez v8, :cond_0

    .line 192
    :try_start_1
    const-string v7, "52428800"
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 194
    .end local v0    # "cachePath":Ljava/lang/String;
    .end local v2    # "reasonableSize":J
    .end local v4    # "spaceAvailable":J
    .end local v6    # "stats":Landroid/os/StatFs;
    :catch_0
    move-exception v1

    .line 195
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 197
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v9, "cer_cache_size"

    invoke-interface {v8, v9, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1

    .line 196
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catchall_0
    move-exception v8

    .line 197
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    const-string v10, "cer_cache_size"

    invoke-interface {v9, v10, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 198
    throw v8
.end method

.method public static getCommentingTools(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 234
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "cer_commenting_tools"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 235
    .local v0, "value":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 237
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "cer_show_commenting_tools"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 238
    const-string v0, "right"

    .line 243
    :cond_0
    :goto_0
    return-object v0

    .line 240
    :cond_1
    const-string v0, "hidden"

    goto :goto_0
.end method

.method public static getConfirmBeforeDeletingComments(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 363
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_confirm_before_deleting_comments"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getCrossOutColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 395
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_cross_out_color"

    const/high16 v2, -0x10000

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getCurrentCloudDirectory(Landroid/content/Context;)Ljava/lang/String;
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 124
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "cer_current_cloud_directory"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 125
    .local v1, "dir":Ljava/lang/String;
    const-string v4, "cloud"

    invoke-static {p0, v4}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 126
    .local v0, "cloudPath":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 128
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const/16 v4, 0x10

    invoke-static {v1, v4}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 132
    .end local v1    # "dir":Ljava/lang/String;
    .local v2, "dir":Ljava/lang/String;
    :try_start_1
    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v4

    if-nez v4, :cond_1

    .line 133
    move-object v1, v0

    .line 141
    .end local v2    # "dir":Ljava/lang/String;
    .restart local v1    # "dir":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 135
    :catch_0
    move-exception v3

    .line 136
    .local v3, "e":Ljava/io/IOException;
    :goto_1
    move-object v1, v0

    .line 138
    goto :goto_0

    .line 139
    .end local v3    # "e":Ljava/io/IOException;
    :cond_0
    move-object v1, v0

    goto :goto_0

    .line 135
    .end local v1    # "dir":Ljava/lang/String;
    .restart local v2    # "dir":Ljava/lang/String;
    :catch_1
    move-exception v3

    move-object v1, v2

    .end local v2    # "dir":Ljava/lang/String;
    .restart local v1    # "dir":Ljava/lang/String;
    goto :goto_1

    .end local v1    # "dir":Ljava/lang/String;
    .restart local v2    # "dir":Ljava/lang/String;
    :cond_1
    move-object v1, v2

    .end local v2    # "dir":Ljava/lang/String;
    .restart local v1    # "dir":Ljava/lang/String;
    goto :goto_0
.end method

.method public static getCurrentDeviceDirectory(Landroid/content/Context;)Ljava/lang/String;
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 145
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "cer_current_device_directory"

    const-string v7, ""

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 146
    .local v0, "dir":Ljava/lang/String;
    invoke-static {}, Lcom/cerience/reader/app/Device;->getStorageRoot()Ljava/lang/String;

    move-result-object v4

    .line 147
    .local v4, "root":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 149
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/16 v5, 0x10

    invoke-static {v0, v5}, Lcom/cerience/reader/app/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "dir":Ljava/lang/String;
    .local v1, "dir":Ljava/lang/String;
    move-object v0, v1

    .line 158
    .end local v1    # "dir":Ljava/lang/String;
    .restart local v0    # "dir":Ljava/lang/String;
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 159
    .local v3, "file":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_1

    :cond_0
    move-object v0, v4

    .line 161
    .end local v0    # "dir":Ljava/lang/String;
    :cond_1
    return-object v0

    .line 150
    .end local v3    # "file":Ljava/io/File;
    .restart local v0    # "dir":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 151
    .local v2, "e":Ljava/io/IOException;
    move-object v0, v4

    .line 153
    goto :goto_0

    .line 154
    .end local v2    # "e":Ljava/io/IOException;
    :cond_2
    move-object v0, v4

    goto :goto_0
.end method

.method public static getDrawingColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 403
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_drawing_color"

    const v2, -0xffff01

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getDrawingFillColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 407
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_drawing_fill_color"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getDrawingWidth(Landroid/content/Context;)F
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 419
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_drawing_width"

    const/high16 v2, 0x40400000    # 3.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public static getFileViewLayout(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 204
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_file_view_layout"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getForeColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 208
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_fore_color"

    const/high16 v2, -0x1000000

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getFreehandColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 427
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_freehand_color"

    const v2, -0xffff01

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getFreehandWidth(Landroid/content/Context;)F
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 435
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_freehand_width"

    const/high16 v2, 0x40000000    # 2.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public static getHighlightColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 379
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_highlight_color"

    const/16 v2, -0x100

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getKeepScreenOn(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 212
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_keep_screen_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getNumBookmarks(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 88
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_num_bookmarks"

    const/16 v2, 0x19

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getNumRecentDocs(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 96
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_num_recent_docs"

    const/16 v2, 0x19

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getPageNavigation(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 216
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_page_navigation"

    const-string v2, "cont"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getReadAloudLang(Landroid/content/Context;)Ljava/util/Locale;
    .locals 8
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 221
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "cer_read_aloud_lang"

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 222
    .local v4, "value":Ljava/lang/String;
    if-nez v4, :cond_0

    .line 223
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 230
    .local v2, "locale":Ljava/util/Locale;
    :goto_0
    return-object v2

    .line 225
    .end local v2    # "locale":Ljava/util/Locale;
    :cond_0
    const/16 v5, 0x7c

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 226
    .local v3, "sepIndex":I
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 227
    .local v1, "language":Ljava/lang/String;
    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 228
    .local v0, "country":Ljava/lang/String;
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v1, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .restart local v2    # "locale":Ljava/util/Locale;
    goto :goto_0
.end method

.method public static getRecentFindInfo(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 104
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_recent_find_info"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 80
    const-string v0, "com.cerience.reader.app_preferences"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static getShowStatusBar(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 247
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_show_status_bar"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getShowToolbars(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 251
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_show_toolbars"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getStickyNoteColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 371
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_sticky_note_color"

    const/16 v2, -0x100

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getTextBoxBorderWidth(Landroid/content/Context;)F
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 467
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_text_box_border_width"

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public static getTextBoxColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 451
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_text_box_text_color"

    const/high16 v2, -0x10000

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getTextBoxFillColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 459
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_text_box_fill_color"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getTextBoxFontSize(Landroid/content/Context;)F
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 443
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_text_box_font_size"

    const/high16 v2, 0x41400000    # 12.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public static getToolbarPinned(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 255
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_toolbar_pinned"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getTrialStartTime(Landroid/content/Context;)J
    .locals 10
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 260
    .local v0, "curTimeMillis":J
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v9, "cer_trial_start_time"

    invoke-interface {v8, v9, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 261
    .local v2, "prefStartTime":J
    const-string v8, "com.cerience.reader.tst"

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 262
    .local v4, "sysPropStartTime":J
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 263
    .local v6, "trialStartTime":J
    cmp-long v8, v6, v0

    if-lez v8, :cond_0

    .line 264
    move-wide v6, v0

    .line 265
    :cond_0
    cmp-long v8, v6, v0

    if-eqz v8, :cond_1

    cmp-long v8, v2, v4

    if-eqz v8, :cond_2

    .line 267
    :cond_1
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v9, "cer_trial_start_time"

    invoke-interface {v8, v9, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 268
    const-string v8, "com.cerience.reader.tst"

    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 270
    :cond_2
    return-wide v6
.end method

.method public static getTrialWarnTime(Landroid/content/Context;)J
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 274
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_trial_warn_time"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getUnderlineColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 387
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_underline_color"

    const v2, -0xff0100

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getVerifiedLicense(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 278
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_verified_license"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getVolumeKeyNavigation(Landroid/content/Context;)Z
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 282
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cer_volume_key_navigation"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static resetTrialOnNewVersion(Landroid/content/Context;I)V
    .locals 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "currentVersionCode"    # I

    .prologue
    .line 286
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "cer_trial_verson_code"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 287
    .local v2, "savedVersionCode":I
    if-ge v2, p1, :cond_0

    .line 288
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 289
    .local v0, "curTimeMillis":J
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "cer_trial_start_time"

    invoke-interface {v3, v4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 290
    const-string v3, "com.cerience.reader.tst"

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 291
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "cer_trial_warn_time"

    const-wide/16 v5, 0x0

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 292
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "cer_trial_verson_code"

    invoke-interface {v3, v4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 294
    .end local v0    # "curTimeMillis":J
    :cond_0
    return-void
.end method

.method public static setAcceptedLicense(Landroid/content/Context;Z)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "accepted"    # Z

    .prologue
    .line 297
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_accepted_license"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 298
    return-void
.end method

.method public static setAppVersionName(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "version"    # Ljava/lang/String;

    .prologue
    .line 301
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_app_version_name"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 302
    return-void
.end method

.method public static setAuthor(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "author"    # Ljava/lang/String;

    .prologue
    .line 359
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_author"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 360
    return-void
.end method

.method public static setBackColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 305
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_back_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 306
    return-void
.end method

.method public static setBrightness(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "brightness"    # I

    .prologue
    .line 309
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_brightness"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 310
    return-void
.end method

.method public static setConfirmBeforeDeletingComments(Landroid/content/Context;Ljava/lang/Boolean;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "confirm"    # Ljava/lang/Boolean;

    .prologue
    .line 367
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_confirm_before_deleting_comments"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 368
    return-void
.end method

.method public static setCrossOutColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 399
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_cross_out_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 400
    return-void
.end method

.method public static setCurrentCloudDirectory(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/lang/String;

    .prologue
    .line 313
    if-eqz p1, :cond_0

    .line 315
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v0

    .line 316
    .local v0, "path":Ljava/lang/String;
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cer_current_cloud_directory"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 321
    .end local v0    # "path":Ljava/lang/String;
    :goto_0
    return-void

    .line 319
    :cond_0
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cer_current_cloud_directory"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 317
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static setCurrentDeviceDirectory(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "dir"    # Ljava/lang/String;

    .prologue
    .line 325
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Base64;->encodeBytes([BI)Ljava/lang/String;

    move-result-object v0

    .line 326
    .local v0, "path":Ljava/lang/String;
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cer_current_device_directory"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 328
    .end local v0    # "path":Ljava/lang/String;
    :goto_0
    return-void

    .line 327
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static setDrawingColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 411
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_drawing_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 412
    return-void
.end method

.method public static setDrawingFillColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 415
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_drawing_fill_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 416
    return-void
.end method

.method public static setDrawingWidth(Landroid/content/Context;F)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "width"    # F

    .prologue
    .line 423
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_drawing_width"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 424
    return-void
.end method

.method public static setFileViewLayout(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "style"    # I

    .prologue
    .line 331
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_file_view_layout"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 332
    return-void
.end method

.method public static setForeColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 335
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_fore_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 336
    return-void
.end method

.method public static setFreehandColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 431
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_freehand_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 432
    return-void
.end method

.method public static setFreehandWidth(Landroid/content/Context;F)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "width"    # F

    .prologue
    .line 439
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_freehand_width"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 440
    return-void
.end method

.method public static setHighlightColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 383
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_highlight_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 384
    return-void
.end method

.method public static setRecentFindInfo(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "recent"    # Ljava/lang/String;

    .prologue
    .line 108
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_recent_find_info"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 109
    return-void
.end method

.method public static setStickyNoteColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 375
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_sticky_note_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 376
    return-void
.end method

.method public static setTextBoxBorderWidth(Landroid/content/Context;F)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "width"    # F

    .prologue
    .line 471
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_text_box_border_width"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 472
    return-void
.end method

.method public static setTextBoxColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 455
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_text_box_text_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 456
    return-void
.end method

.method public static setTextBoxFillColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 463
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_text_box_fill_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 464
    return-void
.end method

.method public static setTextBoxFontSize(Landroid/content/Context;F)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "size"    # F

    .prologue
    .line 447
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_text_box_font_size"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 448
    return-void
.end method

.method public static setToolbarPinned(Landroid/content/Context;Z)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "pinned"    # Z

    .prologue
    .line 339
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_toolbar_pinned"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 340
    return-void
.end method

.method public static setTrialWarnTime(Landroid/content/Context;J)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "time"    # J

    .prologue
    .line 343
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_trial_warn_time"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 344
    return-void
.end method

.method public static setUnderlineColor(Landroid/content/Context;I)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "color"    # I

    .prologue
    .line 391
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_underline_color"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 392
    return-void
.end method

.method public static setVerifiedLicense(Landroid/content/Context;Z)V
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "verified"    # Z

    .prologue
    .line 347
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "cer_verified_license"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 348
    return-void
.end method
