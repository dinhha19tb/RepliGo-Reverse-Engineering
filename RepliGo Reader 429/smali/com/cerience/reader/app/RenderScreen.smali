.class public Lcom/cerience/reader/app/RenderScreen;
.super Landroid/support/v4/app/FragmentActivity;
.source "RenderScreen.java"


# instance fields
.field private rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 49
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    .line 50
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/RenderScreen;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method

.method private copyToTempFile(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "title"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 299
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 300
    .local v1, "cr":Landroid/content/ContentResolver;
    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    .line 301
    .local v3, "is":Ljava/io/InputStream;
    invoke-static {p0, p2}, Lcom/cerience/reader/app/Device;->getTempFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 302
    .local v5, "tempFile":Ljava/io/File;
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 303
    .local v2, "fos":Ljava/io/FileOutputStream;
    const/16 v6, 0x4000

    new-array v0, v6, [B

    .line 305
    .local v0, "buff":[B
    :goto_0
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .local v4, "len":I
    const/4 v6, -0x1

    if-ne v4, v6, :cond_0

    .line 307
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 308
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 309
    return-object v5

    .line 306
    :cond_0
    const/4 v6, 0x0

    invoke-virtual {v2, v0, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0
.end method

.method private getUriForPrintingAndSharing()Landroid/net/Uri;
    .locals 10

    .prologue
    const/4 v9, 0x0

    .line 315
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->autoSaveIfPreferredAndPossible()V

    .line 317
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    .line 318
    .local v1, "rs":Lcom/cerience/reader/app/RenderState;
    new-instance v5, Ljava/io/File;

    iget-object v6, v1, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v4

    .line 325
    .local v4, "uri":Landroid/net/Uri;
    iget-object v5, v1, Lcom/cerience/reader/app/RenderState;->tempFile:Ljava/io/File;

    if-eqz v5, :cond_2

    .line 326
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v2

    .line 327
    .local v2, "state":Ljava/lang/String;
    const-string v5, "mounted"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 329
    :try_start_0
    iget-object v5, v1, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lcom/cerience/reader/app/RenderScreen;->copyToTempFile(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 330
    .local v3, "tempFile":Ljava/io/File;
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lcom/cerience/reader/app/RenderView;->saveModifiedAnnots(Ljava/lang/String;ZZ)V

    .line 331
    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 349
    .end local v2    # "state":Ljava/lang/String;
    .end local v3    # "tempFile":Ljava/io/File;
    :cond_0
    :goto_0
    return-object v4

    .line 332
    .restart local v2    # "state":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 333
    .local v0, "e":Ljava/lang/Exception;
    const/4 v4, 0x0

    .line 334
    const v5, 0x7f040045

    invoke-static {p0, v5, v9}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 337
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    const/4 v4, 0x0

    .line 338
    const v5, 0x7f04003c

    invoke-static {p0, v5, v9}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 340
    .end local v2    # "state":Ljava/lang/String;
    :cond_2
    iget-object v5, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 346
    const v5, 0x7f040126

    invoke-static {p0, v5, v9}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 347
    const/4 v4, 0x0

    goto :goto_0
.end method

.method private handleMenu(I)V
    .locals 14
    .param p1, "id"    # I

    .prologue
    .line 55
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v8

    .line 57
    .local v8, "rs":Lcom/cerience/reader/app/RenderState;
    sparse-switch p1, :sswitch_data_0

    .line 294
    :cond_0
    :goto_0
    return-void

    .line 60
    :sswitch_0
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->backPressed()Z

    goto :goto_0

    .line 63
    :sswitch_1
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v10

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfAnnotList;->hasModifiedAnnots()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 65
    const v10, 0x7f040126

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 68
    :cond_1
    new-instance v2, Lcom/cerience/reader/app/FilesFragment;

    invoke-direct {v2}, Lcom/cerience/reader/app/FilesFragment;-><init>()V

    .line 69
    .local v2, "filesFragment":Lcom/cerience/reader/app/FilesFragment;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 70
    .local v1, "args":Landroid/os/Bundle;
    const-string v10, "arg_fragment_id"

    const/4 v11, 0x2

    invoke-virtual {v1, v10, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 71
    const-string v10, "arg_cur_dir"

    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getCurrentDeviceDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-virtual {v2, v1}, Lcom/cerience/reader/app/FilesFragment;->setArguments(Landroid/os/Bundle;)V

    .line 73
    new-instance v10, Lcom/cerience/reader/app/RenderScreen$1;

    invoke-direct {v10, p0, v2}, Lcom/cerience/reader/app/RenderScreen$1;-><init>(Lcom/cerience/reader/app/RenderScreen;Lcom/cerience/reader/app/FilesFragment;)V

    invoke-virtual {v2, v10}, Lcom/cerience/reader/app/FilesFragment;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 86
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v10

    const-string v11, "tag_open_file_dialog"

    invoke-virtual {v2, v10, v11}, Lcom/cerience/reader/app/FilesFragment;->show(Landroid/support/v4/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_0

    .line 90
    .end local v1    # "args":Landroid/os/Bundle;
    .end local v2    # "filesFragment":Lcom/cerience/reader/app/FilesFragment;
    :sswitch_2
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->doSave()V

    goto :goto_0

    .line 93
    :sswitch_3
    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {p0, v10, v11}, Lcom/cerience/reader/app/RenderScreen;->showSaveAs(ZZ)V

    goto :goto_0

    .line 96
    :sswitch_4
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderScreen;->getUriForPrintingAndSharing()Landroid/net/Uri;

    move-result-object v9

    .line 97
    .local v9, "uri":Landroid/net/Uri;
    if-eqz v9, :cond_0

    .line 98
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-static {p0, v10, v9}, Lcom/cerience/reader/app/Utils;->createShareIntent(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v5

    .line 99
    .local v5, "intent":Landroid/content/Intent;
    const/4 v10, 0x0

    invoke-static {v5, v10}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v10

    invoke-virtual {p0, v10}, Lcom/cerience/reader/app/RenderScreen;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 103
    .end local v5    # "intent":Landroid/content/Intent;
    .end local v9    # "uri":Landroid/net/Uri;
    :sswitch_5
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showViewPopup()V

    goto :goto_0

    .line 106
    :sswitch_6
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showBookmarksPopup()V

    goto :goto_0

    .line 109
    :sswitch_7
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showCommentsPopup()V

    goto :goto_0

    .line 112
    :sswitch_8
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showSearchPopup()V

    goto/16 :goto_0

    .line 115
    :sswitch_9
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 118
    :sswitch_a
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 121
    :sswitch_b
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x9c4

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 124
    :sswitch_c
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x1388

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 127
    :sswitch_d
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x19c8

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 130
    :sswitch_e
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x1d4c

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 133
    :sswitch_f
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x2328

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 136
    :sswitch_10
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x2710

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 139
    :sswitch_11
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x30d4

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 142
    :sswitch_12
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x3a98

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 145
    :sswitch_13
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x4e20

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 148
    :sswitch_14
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x7530

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 151
    :sswitch_15
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const v11, 0x9c40

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_0

    .line 154
    :sswitch_16
    new-instance v0, Lcom/cerience/reader/app/AddBookmarkDialog;

    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-direct {v0, p0, v10}, Lcom/cerience/reader/app/AddBookmarkDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V

    .line 155
    .local v0, "addBookmarkDlg":Lcom/cerience/reader/app/AddBookmarkDialog;
    invoke-virtual {v0}, Lcom/cerience/reader/app/AddBookmarkDialog;->show()V

    goto/16 :goto_0

    .line 158
    .end local v0    # "addBookmarkDlg":Lcom/cerience/reader/app/AddBookmarkDialog;
    :sswitch_17
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v6

    .line 159
    .local v6, "pageNum":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v10

    if-ge v4, v10, :cond_0

    .line 160
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 161
    .local v7, "pageNum2":I
    if-ne v6, v7, :cond_2

    .line 162
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10, v4}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    .line 163
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->names:Ljava/util/Vector;

    invoke-virtual {v10, v4}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    .line 164
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    invoke-static {p0, v10}, Lcom/cerience/reader/app/Bookmarks;->add(Landroid/content/Context;Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;)V

    goto/16 :goto_0

    .line 159
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 170
    .end local v4    # "i":I
    .end local v6    # "pageNum":I
    .end local v7    # "pageNum2":I
    :sswitch_18
    new-instance v3, Lcom/cerience/reader/app/GoToPageDialog;

    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-direct {v3, p0, v10}, Lcom/cerience/reader/app/GoToPageDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V

    .line 171
    .local v3, "goToPageDlg":Lcom/cerience/reader/app/GoToPageDialog;
    invoke-virtual {v3}, Lcom/cerience/reader/app/GoToPageDialog;->show()V

    goto/16 :goto_0

    .line 174
    .end local v3    # "goToPageDlg":Lcom/cerience/reader/app/GoToPageDialog;
    :sswitch_19
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->showOverlayBars(Z)V

    .line 175
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v10, v10, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v10}, Lcom/cerience/reader/app/TTSHelper;->start()V

    goto/16 :goto_0

    .line 178
    :sswitch_1a
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, -0x5a

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->rotate(I)V

    goto/16 :goto_0

    .line 181
    :sswitch_1b
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0x5a

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->rotate(I)V

    goto/16 :goto_0

    .line 184
    :sswitch_1c
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/16 v11, 0xb4

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->rotate(I)V

    goto/16 :goto_0

    .line 187
    :sswitch_1d
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->okToPrint()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 188
    invoke-direct {p0}, Lcom/cerience/reader/app/RenderScreen;->getUriForPrintingAndSharing()Landroid/net/Uri;

    move-result-object v9

    .line 189
    .restart local v9    # "uri":Landroid/net/Uri;
    if-eqz v9, :cond_0

    .line 190
    new-instance v5, Landroid/content/Intent;

    const-class v10, Lcom/cerience/reader/app/PrintDialog;

    invoke-direct {v5, p0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 191
    .restart local v5    # "intent":Landroid/content/Intent;
    const-string v10, "application/pdf"

    invoke-virtual {v5, v9, v10}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 192
    const-string v10, "title"

    iget-object v11, v8, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 193
    invoke-virtual {p0, v5}, Lcom/cerience/reader/app/RenderScreen;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 196
    .end local v5    # "intent":Landroid/content/Intent;
    .end local v9    # "uri":Landroid/net/Uri;
    :cond_3
    const v10, 0x7f04012a

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto/16 :goto_0

    .line 200
    :sswitch_1e
    if-eqz v8, :cond_4

    iget-boolean v10, v8, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v10, :cond_4

    .line 201
    invoke-static {p0, v8}, Lcom/cerience/reader/app/Utils;->showPropertiesDlg(Landroid/content/Context;Lcom/cerience/reader/app/RenderState;)V

    goto/16 :goto_0

    .line 202
    :cond_4
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->showWaitPageLoad(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 205
    :sswitch_1f
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->showSettings()V

    goto/16 :goto_0

    .line 210
    :sswitch_2f
    invoke-static {p0}, Lcom/cerience/reader/app/TableImageRotationDialog;->show(Landroid/content/Context;)V
    goto/16 :goto_0

    :sswitch_20
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->onActionModeDone()V

    goto/16 :goto_0

    .line 213
    :sswitch_21
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->okToExtractText()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 214
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->copySelection()V

    .line 218
    :goto_2
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    goto/16 :goto_0

    .line 216
    :cond_5
    const v10, 0x7f040128

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_2

    .line 224
    :sswitch_22
    const v10, 0x7f0700a2

    if-ne p1, v10, :cond_6

    .line 225
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x3

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->setSelectionTool(I)V

    .line 231
    :goto_3
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    goto/16 :goto_0

    .line 226
    :cond_6
    const v10, 0x7f0700a0

    if-ne p1, v10, :cond_7

    .line 227
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->setSelectionTool(I)V

    goto :goto_3

    .line 229
    :cond_7
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->setSelectionTool(I)V

    goto :goto_3

    .line 234
    :sswitch_23
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->allowAnnotationEdits()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 235
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x1

    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f040085

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Lcom/cerience/reader/app/RenderView;->addAnnotation(ILjava/lang/String;)V

    .line 239
    :goto_4
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    goto/16 :goto_0

    .line 237
    :cond_8
    const v10, 0x7f040127

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_4

    .line 242
    :sswitch_24
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->selectAll()V

    goto/16 :goto_0

    .line 245
    :sswitch_25
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->okToExtractText()Z

    move-result v10

    if-eqz v10, :cond_9

    .line 246
    new-instance v5, Landroid/content/Intent;

    const-string v10, "android.intent.action.SEND"

    invoke-direct {v5, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 247
    .restart local v5    # "intent":Landroid/content/Intent;
    const-string v10, "text/plain"

    invoke-virtual {v5, v10}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 248
    const-string v10, "android.intent.extra.TEXT"

    iget-object v11, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    const/4 v10, 0x0

    invoke-static {v5, v10}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v10

    invoke-virtual {p0, v10}, Lcom/cerience/reader/app/RenderScreen;->startActivity(Landroid/content/Intent;)V

    .line 250
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    goto/16 :goto_0

    .line 252
    .end local v5    # "intent":Landroid/content/Intent;
    :cond_9
    const v10, 0x7f040128

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto/16 :goto_0

    .line 256
    :sswitch_26
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->okToExtractText()Z

    move-result v10

    if-eqz v10, :cond_a

    .line 257
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v10

    invoke-static {p0, v10}, Lcom/cerience/reader/app/Utils;->showLookup(Landroid/app/Activity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 259
    :cond_a
    const v10, 0x7f040128

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto/16 :goto_0

    .line 263
    :sswitch_27
    iget-object v10, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/CpdfRender;->okToExtractText()Z

    move-result v10

    if-eqz v10, :cond_b

    .line 264
    new-instance v5, Landroid/content/Intent;

    const-string v10, "android.intent.action.WEB_SEARCH"

    invoke-direct {v5, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 265
    .restart local v5    # "intent":Landroid/content/Intent;
    const-string v10, "query"

    iget-object v11, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11}, Lcom/cerience/reader/app/RenderView;->getSelectedText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 266
    const/4 v10, 0x0

    invoke-static {v5, v10}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v10

    invoke-virtual {p0, v10}, Lcom/cerience/reader/app/RenderScreen;->startActivity(Landroid/content/Intent;)V

    .line 267
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    goto/16 :goto_0

    .line 269
    .end local v5    # "intent":Landroid/content/Intent;
    :cond_b
    const v10, 0x7f040128

    const/4 v11, 0x0

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto/16 :goto_0

    .line 273
    :sswitch_28
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showAnnotDeleteDialog()V

    goto/16 :goto_0

    .line 276
    :sswitch_29
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->undoEdit()V

    goto/16 :goto_0

    .line 279
    :sswitch_2a
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->showColorPicker(I)V

    goto/16 :goto_0

    .line 282
    :sswitch_2b
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->showColorPicker(I)V

    goto/16 :goto_0

    .line 285
    :sswitch_2c
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showFontSizePicker()V

    goto/16 :goto_0

    .line 288
    :sswitch_2d
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showThicknessPicker()V

    goto/16 :goto_0

    .line 291
    :sswitch_2e
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->showNoteDialog()V

    goto/16 :goto_0

    .line 57
    nop

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_0
        0x7f07001c -> :sswitch_20
        0x7f07006d -> :sswitch_2a
        0x7f07006e -> :sswitch_2e
        0x7f07006f -> :sswitch_28
        0x7f070070 -> :sswitch_4
        0x7f070079 -> :sswitch_1f
        0x7f07007a -> :sswitch_29
        0x7f07007b -> :sswitch_2d
        0x7f07007d -> :sswitch_1
        0x7f07007e -> :sswitch_2
        0x7f07007f -> :sswitch_3
        0x7f070080 -> :sswitch_1d
        0x7f070081 -> :sswitch_1e
        0x7f070082 -> :sswitch_5
        0x7f070083 -> :sswitch_6
        0x7f070084 -> :sswitch_7
        0x7f070085 -> :sswitch_8
        0x7f070087 -> :sswitch_9
        0x7f070088 -> :sswitch_a
        0x7f070089 -> :sswitch_b
        0x7f07008a -> :sswitch_c
        0x7f07008b -> :sswitch_d
        0x7f07008c -> :sswitch_e
        0x7f07008d -> :sswitch_f
        0x7f07008e -> :sswitch_10
        0x7f07008f -> :sswitch_11
        0x7f070090 -> :sswitch_12
        0x7f070091 -> :sswitch_13
        0x7f070092 -> :sswitch_14
        0x7f070093 -> :sswitch_15
        0x7f070094 -> :sswitch_16
        0x7f070095 -> :sswitch_17
        0x7f070096 -> :sswitch_18
        0x7f070097 -> :sswitch_19
        0x7f070099 -> :sswitch_1a
        0x7f07009a -> :sswitch_1b
        0x7f07009b -> :sswitch_1c
        0x7f07009c -> :sswitch_24
        0x7f07009d -> :sswitch_2b
        0x7f07009e -> :sswitch_2c
        0x7f07009f -> :sswitch_21
        0x7f0700a0 -> :sswitch_22
        0x7f0700a1 -> :sswitch_22
        0x7f0700a2 -> :sswitch_22
        0x7f0700a3 -> :sswitch_23
        0x7f0700a4 -> :sswitch_25
        0x7f0700a5 -> :sswitch_26
        0x7f0700a6 -> :sswitch_27
        0x7f0700a8 -> :sswitch_2f
    .end sparse-switch
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 354
    const/16 v0, 0x2712

    if-ne p1, v0, :cond_0

    .line 355
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->updateLayout()V

    .line 357
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->updateAnnotAuthor()V

    .line 358
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->handleStatusBarVisibility(Landroid/app/Activity;)V

    .line 359
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getKeepScreenOn(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/cerience/reader/app/Utils;->setKeepScreenOn(Landroid/app/Activity;Z)V

    .line 361
    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 365
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->backPressed()Z

    .line 366
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 370
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 373
    iget-object v2, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    if-eqz v2, :cond_1

    .line 374
    iget-object v2, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    .line 375
    .local v1, "rs":Lcom/cerience/reader/app/RenderState;
    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v2, :cond_0

    .line 376
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 377
    .local v0, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 378
    iget-object v2, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/render/RenderContext;->updateDisplaySize(II)V

    .line 381
    .end local v0    # "dm":Landroid/util/DisplayMetrics;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v2, v2, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/app/ObjectSelector;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 383
    .end local v1    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 387
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 389
    invoke-static {p0}, Lcom/cerience/reader/app/Utils;->handleStatusBarVisibility(Landroid/app/Activity;)V

    .line 390
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getKeepScreenOn(Landroid/content/Context;)Z

    move-result v6

    invoke-static {p0, v6}, Lcom/cerience/reader/app/Utils;->setKeepScreenOn(Landroid/app/Activity;Z)V

    .line 393
    const v6, 0x7f030022

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/RenderScreen;->setContentView(I)V

    .line 394
    const v6, 0x7f070051

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/RenderScreen;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/app/RenderView;

    iput-object v6, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    .line 395
    iget-object v6, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    new-instance v7, Lcom/cerience/reader/app/ActionBarHelper;

    invoke-direct {v7, p0}, Lcom/cerience/reader/app/ActionBarHelper;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v6, v7}, Lcom/cerience/reader/app/RenderView;->setActionBarHelper(Lcom/cerience/reader/app/ActionBarHelper;)V

    .line 399
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/pm/PackageManager;->getSystemSharedLibraryNames()[Ljava/lang/String;

    move-result-object v2

    .line 400
    .local v2, "libNames":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v6, v2

    if-lt v1, v6, :cond_1

    .line 416
    :cond_0
    :goto_1
    const v6, 0x7f070053

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/RenderScreen;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/OverlayBars;

    .line 417
    .local v3, "overlayBars":Lcom/cerience/reader/app/OverlayBars;
    iget-object v6, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6, v3}, Lcom/cerience/reader/app/RenderView;->setOverlayBars(Lcom/cerience/reader/app/OverlayBars;)V

    .line 420
    const v6, 0x7f070052

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/RenderScreen;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/app/Toolbar;

    .line 421
    .local v5, "toolbar":Lcom/cerience/reader/app/Toolbar;
    iget-object v6, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6, v5}, Lcom/cerience/reader/app/RenderView;->setToolbar(Lcom/cerience/reader/app/Toolbar;)V

    .line 423
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/RenderScreen;->onNewIntent(Landroid/content/Intent;)V

    .line 425
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    new-instance v7, Lcom/cerience/reader/app/RenderScreen$2;

    invoke-direct {v7, p0}, Lcom/cerience/reader/app/RenderScreen$2;-><init>(Lcom/cerience/reader/app/RenderScreen;)V

    invoke-virtual {v6, v7}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 434
    return-void

    .line 401
    .end local v3    # "overlayBars":Lcom/cerience/reader/app/OverlayBars;
    .end local v5    # "toolbar":Lcom/cerience/reader/app/Toolbar;
    :cond_1
    aget-object v6, v2, v1

    const-string v7, "com.samsung.device"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 404
    iget-object v6, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    .line 405
    .local v4, "parent":Landroid/view/ViewParent;
    if-eqz v4, :cond_0

    .line 406
    invoke-interface {v4}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 407
    .local v0, "frame":Landroid/view/ViewParent;
    if-eqz v0, :cond_0

    instance-of v6, v0, Landroid/widget/FrameLayout;

    if-eqz v6, :cond_0

    .line 408
    check-cast v0, Landroid/widget/FrameLayout;

    .end local v0    # "frame":Landroid/view/ViewParent;
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 400
    .end local v4    # "parent":Landroid/view/ViewParent;
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 438
    invoke-virtual {p0}, Lcom/cerience/reader/app/RenderScreen;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0a0005

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 439
    const/4 v0, 0x1

    return v0
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 444
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    .line 445
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 7
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 449
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    .line 450
    .local v2, "rs":Lcom/cerience/reader/app/RenderState;
    if-eqz v2, :cond_3

    iget-boolean v5, v2, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v5, :cond_3

    .line 451
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v5, v3}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 454
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v4

    .line 492
    :cond_0
    :goto_0
    return v4

    .line 458
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v5}, Lcom/cerience/reader/app/ObjectSelector;->isEditing()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 459
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3, p1, p2}, Lcom/cerience/reader/app/RenderView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 461
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v4

    goto :goto_0

    .line 464
    :cond_2
    const/16 v5, 0x1e

    if-ne p1, v5, :cond_4

    .line 465
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->showBookmarksPopup()V

    .line 492
    :cond_3
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v4

    goto :goto_0

    .line 466
    :cond_4
    const/16 v5, 0x22

    if-eq p1, v5, :cond_5

    const/16 v5, 0x54

    if-ne p1, v5, :cond_6

    .line 467
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->showSearchPopup()V

    goto :goto_1

    .line 468
    :cond_6
    const/16 v5, 0x23

    if-ne p1, v5, :cond_7

    .line 469
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v3

    if-le v3, v4, :cond_3

    .line 470
    const v3, 0x7f070096

    invoke-direct {p0, v3}, Lcom/cerience/reader/app/RenderScreen;->handleMenu(I)V

    goto :goto_1

    .line 471
    :cond_7
    const/16 v5, 0x25

    if-ne p1, v5, :cond_8

    .line 472
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->zoomIn()V

    goto :goto_1

    .line 473
    :cond_8
    const/16 v5, 0x2b

    if-ne p1, v5, :cond_9

    .line 474
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->zoomOut()V

    goto :goto_1

    .line 475
    :cond_9
    const/16 v5, 0x2a

    if-ne p1, v5, :cond_a

    .line 476
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v1

    .line 477
    .local v1, "numPages":I
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v0

    .line 478
    .local v0, "curPage":I
    if-ge v0, v1, :cond_3

    .line 479
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v3, v5, v6, v4, v4}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    goto :goto_1

    .line 480
    .end local v0    # "curPage":I
    .end local v1    # "numPages":I
    :cond_a
    const/16 v5, 0x2c

    if-ne p1, v5, :cond_b

    .line 481
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v0

    .line 482
    .restart local v0    # "curPage":I
    if-le v0, v4, :cond_3

    .line 483
    iget-object v3, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {v3, v5, v6, v4, v4}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    goto :goto_1

    .line 484
    .end local v0    # "curPage":I
    :cond_b
    const/16 v5, 0x2e

    if-ne p1, v5, :cond_d

    .line 485
    iget-object v5, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v6, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v6

    if-eqz v6, :cond_c

    :goto_2
    invoke-virtual {v5, v3}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V

    goto :goto_1

    :cond_c
    move v3, v4

    goto :goto_2

    .line 486
    :cond_d
    const/16 v4, 0x33

    if-ne p1, v4, :cond_3

    .line 487
    iget-object v4, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 488
    iget-object v4, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/app/RenderView;->setReadMode(Z)V

    .line 489
    :cond_e
    iget-object v4, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/app/RenderView;->performZoom(I)V

    goto/16 :goto_1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 19
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 498
    const/4 v11, 0x0

    .line 499
    .local v11, "docLoaded":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 500
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v11, v2, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    .line 501
    if-eqz v11, :cond_0

    .line 503
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Lcom/cerience/reader/app/RenderView;->closeDocWithSave(Z)Z

    .line 508
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/app/RenderScreen;->setIntent(Landroid/content/Intent;)V

    .line 510
    const/4 v5, 0x0

    .line 511
    .local v5, "docTitle":Ljava/lang/String;
    const/4 v15, 0x0

    .line 512
    .local v15, "pathName":Ljava/lang/String;
    const/4 v7, 0x0

    .line 513
    .local v7, "tempFile":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    .line 514
    .local v3, "uri":Landroid/net/Uri;
    if-eqz v3, :cond_2

    .line 516
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getScheme()Ljava/lang/String;

    move-result-object v16

    .line 517
    .local v16, "scheme":Ljava/lang/String;
    invoke-virtual {v3}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v14

    .line 525
    .local v14, "lastPathSegment":Ljava/lang/String;
    const-string v2, "content"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 527
    if-eqz v14, :cond_1

    .line 528
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v8, "file://"

    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 530
    const/4 v2, 0x7

    invoke-virtual {v14, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    .line 531
    sget-char v2, Ljava/io/File;->separatorChar:C

    invoke-virtual {v15, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v15, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 542
    :cond_1
    :goto_0
    if-nez v5, :cond_2

    .line 544
    move-object/from16 v0, p0

    invoke-static {v0, v3}, Lcom/cerience/reader/app/NameHelper;->getName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 546
    :try_start_0
    move-object/from16 v0, p0

    invoke-direct {v0, v3, v5}, Lcom/cerience/reader/app/RenderScreen;->copyToTempFile(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 547
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v15

    .line 560
    .end local v14    # "lastPathSegment":Ljava/lang/String;
    .end local v16    # "scheme":Ljava/lang/String;
    :cond_2
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/RenderScreen;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v8, 0x7f040025

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 561
    .local v18, "title":Ljava/lang/String;
    if-eqz v5, :cond_3

    .line 562
    move-object/from16 v18, v5

    .line 564
    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderScreen;->setTitle(Ljava/lang/CharSequence;)V

    .line 567
    const v9, 0x20001

    .line 569
    .local v9, "layout":I
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getPageNavigation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "cont"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 570
    const v9, 0x20001

    .line 578
    :goto_2
    const-string v2, "password"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 579
    .local v6, "password":Ljava/lang/String;
    const-string v2, "fileItem"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 580
    .local v17, "str":Ljava/lang/String;
    if-eqz v17, :cond_9

    .line 581
    new-instance v4, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, v17

    invoke-direct {v4, v0}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;)V

    .line 585
    .local v4, "fileItem":Lcom/cerience/reader/app/FileItem;
    :goto_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v8, 0x0

    const/4 v10, 0x1

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/app/RenderView;->initView(Landroid/net/Uri;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;IIZ)V

    .line 589
    if-eqz v11, :cond_4

    .line 590
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 592
    .end local v4    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v6    # "password":Ljava/lang/String;
    .end local v9    # "layout":I
    .end local v17    # "str":Ljava/lang/String;
    .end local v18    # "title":Ljava/lang/String;
    :cond_4
    :goto_4
    return-void

    .line 532
    .restart local v14    # "lastPathSegment":Ljava/lang/String;
    .restart local v16    # "scheme":Ljava/lang/String;
    :cond_5
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v8, ".pdf"

    invoke-virtual {v2, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 534
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 535
    .local v13, "file":Ljava/io/File;
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 536
    move-object v15, v14

    .line 537
    sget-char v2, Ljava/io/File;->separatorChar:C

    invoke-virtual {v15, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v15, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_0

    .line 548
    .end local v13    # "file":Ljava/io/File;
    :catch_0
    move-exception v12

    .line 549
    .local v12, "e":Ljava/lang/Exception;
    const v2, 0x7f040044

    const/4 v8, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v8}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_4

    .line 553
    .end local v12    # "e":Ljava/lang/Exception;
    :cond_6
    const-string v2, "file"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 554
    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v15

    .line 555
    move-object v5, v14

    goto/16 :goto_1

    .line 571
    .end local v14    # "lastPathSegment":Ljava/lang/String;
    .end local v16    # "scheme":Ljava/lang/String;
    .restart local v9    # "layout":I
    .restart local v18    # "title":Ljava/lang/String;
    :cond_7
    invoke-static/range {p0 .. p0}, Lcom/cerience/reader/app/Prefs;->getPageNavigation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "horz"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 572
    const v9, 0x10002

    .line 573
    goto :goto_2

    .line 574
    :cond_8
    const v9, 0x20002

    goto/16 :goto_2

    .line 583
    .restart local v6    # "password":Ljava/lang/String;
    .restart local v17    # "str":Ljava/lang/String;
    :cond_9
    new-instance v4, Lcom/cerience/reader/app/FileItem;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v2}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/io/File;)V

    .restart local v4    # "fileItem":Lcom/cerience/reader/app/FileItem;
    goto :goto_3
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 697
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 698
    .local v0, "id":I
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/RenderScreen;->handleMenu(I)V

    .line 699
    const/4 v1, 0x1

    return v1
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 596
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    if-eqz v0, :cond_0

    .line 597
    iget-object v0, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TTSHelper;->cancel()Z

    .line 607
    :cond_0
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onPause()V

    .line 608
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 14
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 614
    invoke-static {}, Lcom/cerience/reader/app/ActionBarHelper;->isSystemMenuButtonAvailable()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 616
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 621
    :cond_0
    const v10, 0x7f0a0005

    invoke-static {p0, v10, v11}, Lcom/cerience/reader/app/ActionBarHelper;->getActionMenuItems(Landroid/app/Activity;IZ)Ljava/util/Vector;

    move-result-object v5

    .line 622
    .local v5, "items":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    invoke-virtual {v5}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_c

    .line 633
    const v10, 0x7f07007e

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 634
    .local v4, "item":Landroid/view/MenuItem;
    if-eqz v4, :cond_2

    .line 635
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10, v11}, Lcom/cerience/reader/app/RenderView;->canSave(Z)Z

    move-result v10

    invoke-interface {v4, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 638
    :cond_2
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 640
    const v10, 0x7f070087

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 641
    if-eqz v4, :cond_3

    .line 642
    invoke-interface {v4, v11}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 644
    :cond_3
    const v10, 0x7f070088

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 645
    if-eqz v4, :cond_4

    .line 646
    invoke-interface {v4, v11}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 650
    :cond_4
    const v10, 0x7f070098

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 651
    if-eqz v4, :cond_5

    .line 652
    invoke-interface {v4, v11}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 657
    :cond_5
    const/4 v2, 0x0

    .line 658
    .local v2, "found":Z
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v9

    .line 659
    .local v9, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v13, 0x0

    invoke-virtual {v10, v13}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v7

    .line 660
    .local v7, "pageNum":I
    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    if-eqz v10, :cond_7

    .line 661
    iget-object v10, v9, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v10, v10, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v10}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_6
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-nez v10, :cond_d

    .line 669
    .end local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_7
    :goto_1
    const v10, 0x7f070094

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 670
    if-eqz v4, :cond_8

    .line 671
    if-eqz v2, :cond_e

    move v10, v11

    :goto_2
    invoke-interface {v4, v10}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 673
    :cond_8
    const v10, 0x7f070095

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 674
    if-eqz v4, :cond_9

    .line 675
    invoke-interface {v4, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 679
    :cond_9
    const v10, 0x7f070096

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 680
    if-eqz v4, :cond_a

    .line 681
    iget-object v10, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v10

    if-le v10, v12, :cond_f

    move v10, v12

    :goto_3
    invoke-interface {v4, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 685
    :cond_a
    invoke-static {}, Lcom/cerience/reader/app/Utils;->isNook()Z

    move-result v10

    if-eqz v10, :cond_b

    .line 686
    const v10, 0x7f070097

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 687
    if-eqz v4, :cond_b

    .line 688
    invoke-interface {v4, v11}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 692
    :cond_b
    return v12

    .line 623
    .end local v2    # "found":Z
    .end local v4    # "item":Landroid/view/MenuItem;
    .end local v7    # "pageNum":I
    .end local v9    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_c
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 624
    .local v0, "actionItem":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getShownAsAction()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 625
    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getItemId()I

    move-result v10

    invoke-interface {p1, v10}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v6

    .line 626
    .local v6, "menuItem":Landroid/view/MenuItem;
    if-eqz v6, :cond_1

    .line 627
    invoke-interface {v6, v11}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto/16 :goto_0

    .line 662
    .end local v0    # "actionItem":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    .end local v6    # "menuItem":Landroid/view/MenuItem;
    .restart local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .restart local v2    # "found":Z
    .restart local v4    # "item":Landroid/view/MenuItem;
    .restart local v7    # "pageNum":I
    .restart local v9    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_d
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 663
    .local v8, "pageNum2":Ljava/lang/Integer;
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v7, v10, :cond_6

    .line 664
    const/4 v2, 0x1

    .line 665
    goto :goto_1

    .end local v1    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .end local v8    # "pageNum2":Ljava/lang/Integer;
    :cond_e
    move v10, v12

    .line 671
    goto :goto_2

    :cond_f
    move v10, v11

    .line 681
    goto :goto_3
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 704
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onResume()V

    .line 707
    invoke-static {p0}, Lcom/cerience/reader/app/Prefs;->getBrightness(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/cerience/reader/app/Utils;->setBrightness(Landroid/app/Activity;I)V

    .line 708
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 2
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 712
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/support/v4/app/FragmentActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 713
    return-void
.end method

.method public showSaveAs(ZZ)V
    .locals 2
    .param p1, "closeDoc"    # Z
    .param p2, "exit"    # Z

    .prologue
    .line 722
    new-instance v0, Lcom/cerience/reader/app/SaveAsDialog;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/app/SaveAsDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V

    .line 723
    .local v0, "dlg":Lcom/cerience/reader/app/SaveAsDialog;
    if-eqz p1, :cond_0

    .line 724
    new-instance v1, Lcom/cerience/reader/app/RenderScreen$3;

    invoke-direct {v1, p0, p2}, Lcom/cerience/reader/app/RenderScreen$3;-><init>(Lcom/cerience/reader/app/RenderScreen;Z)V

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/SaveAsDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 731
    :cond_0
    invoke-virtual {v0}, Lcom/cerience/reader/app/SaveAsDialog;->show()V

    .line 732
    return-void
.end method

.method public showSettings()V
    .locals 3

    .prologue
    .line 716
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/cerience/reader/app/SettingsScreen;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 717
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "general_settings"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 718
    const/16 v1, 0x2712

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/RenderScreen;->startActivityForResult(Landroid/content/Intent;I)V

    .line 719
    return-void
.end method

.method public updateSiblingViews(Z)V
    .locals 2
    .param p1, "invalidateOnly"    # Z

    .prologue
    .line 735
    iget-object v1, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderScreen;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v1, :cond_0

    .line 736
    const v1, 0x7f070053

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/RenderScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/OverlayBars;

    .line 737
    .local v0, "overlayBars":Lcom/cerience/reader/app/OverlayBars;
    if-eqz v0, :cond_0

    .line 738
    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/OverlayBars;->updateViews(Z)V

    .line 741
    .end local v0    # "overlayBars":Lcom/cerience/reader/app/OverlayBars;
    :cond_0
    return-void
.end method
