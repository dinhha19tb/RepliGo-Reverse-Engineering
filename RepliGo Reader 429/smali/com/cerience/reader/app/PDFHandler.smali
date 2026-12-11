.class public Lcom/cerience/reader/app/PDFHandler;
.super Landroid/os/Handler;
.source "PDFHandler.java"

# interfaces
.implements Lcom/cerience/reader/render/PDFObserver;


# static fields
.field private static final MSG_WHAT:I = 0x1


# instance fields
.field private lastUpdateTime:J

.field private rs:Lcom/cerience/reader/app/RenderState;

.field private rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/RenderState;)V
    .locals 0
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "rs"    # Lcom/cerience/reader/app/RenderState;

    .prologue
    .line 31
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    .line 33
    iput-object p2, p0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    .line 34
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 37
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/PDFHandler;->removeMessages(I)V

    .line 38
    iput-object v1, p0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    .line 39
    iput-object v1, p0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    .line 40
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 30
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 45
    move-object/from16 v0, p1

    iget v0, v0, Landroid/os/Message;->arg1:I

    move/from16 v27, v0

    .line 46
    .local v27, "status":I
    move-object/from16 v0, p1

    iget v0, v0, Landroid/os/Message;->arg2:I

    move/from16 v24, v0

    .line 49
    .local v24, "progressOrError":I
    const/16 v3, 0xa

    move/from16 v0, v27

    if-eq v0, v3, :cond_0

    .line 50
    const/16 v3, 0xf

    move/from16 v0, v27

    if-eq v0, v3, :cond_0

    .line 51
    const/4 v3, 0x7

    move/from16 v0, v27

    if-eq v0, v3, :cond_0

    .line 52
    const/16 v3, 0x9

    move/from16 v0, v27

    if-eq v0, v3, :cond_0

    .line 53
    const/16 v3, 0x11

    move/from16 v0, v27

    if-eq v0, v3, :cond_0

    .line 54
    const/16 v3, 0x12

    move/from16 v0, v27

    if-ne v0, v3, :cond_2

    .line 55
    :cond_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v0, v24

    if-eq v0, v3, :cond_2

    .line 241
    :cond_1
    :goto_0
    return-void

    .line 60
    :cond_2
    const/4 v3, 0x1

    move/from16 v0, v27

    if-ne v0, v3, :cond_3

    .line 61
    :try_start_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->docError:Z

    .line 62
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x1

    move/from16 v0, v24

    invoke-static {v3, v0, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 63
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 236
    :catch_0
    move-exception v18

    .line 237
    .local v18, "e":Ljava/lang/OutOfMemoryError;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->docError:Z

    .line 238
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f040048

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 239
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_0

    .line 64
    .end local v18    # "e":Ljava/lang/OutOfMemoryError;
    :cond_3
    const/4 v3, 0x4

    move/from16 v0, v27

    if-ne v0, v3, :cond_4

    .line 65
    :try_start_1
    new-instance v23, Lcom/cerience/reader/app/PasswordDialog;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, v23

    invoke-direct {v0, v3, v4}, Lcom/cerience/reader/app/PasswordDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V

    .line 66
    .local v23, "passwordDlg":Lcom/cerience/reader/app/PasswordDialog;
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/app/PasswordDialog;->show()V

    goto :goto_0

    .line 67
    .end local v23    # "passwordDlg":Lcom/cerience/reader/app/PasswordDialog;
    :cond_4
    const/4 v3, 0x5

    move/from16 v0, v27

    if-ne v0, v3, :cond_5

    .line 68
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 69
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f040042

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 70
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 71
    :cond_5
    const/16 v3, 0xe

    move/from16 v0, v27

    if-ne v0, v3, :cond_6

    .line 72
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 73
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f040048

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 74
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 75
    :cond_6
    const/4 v3, 0x2

    move/from16 v0, v27

    if-eq v0, v3, :cond_1

    .line 76
    const/4 v3, 0x6

    move/from16 v0, v27

    if-ne v0, v3, :cond_8

    .line 77
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_1

    .line 79
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v3}, Lcom/cerience/reader/render/RenderContext;->isRendering()Z

    move-result v3

    if-nez v3, :cond_1

    .line 80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    .line 81
    .local v15, "curTime":J
    move-object/from16 v0, p0

    iget-wide v3, v0, Lcom/cerience/reader/app/PDFHandler;->lastUpdateTime:J

    sub-long v3, v15, v3

    const-wide/16 v5, 0x1f4

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    .line 82
    move-object/from16 v0, p0

    iput-wide v15, v0, Lcom/cerience/reader/app/PDFHandler;->lastUpdateTime:J

    .line 83
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 84
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getUseBitmapForProgress()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 88
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 90
    :cond_7
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    goto/16 :goto_0

    .line 95
    .end local v15    # "curTime":J
    :cond_8
    const/4 v3, 0x7

    move/from16 v0, v27

    if-ne v0, v3, :cond_9

    .line 96
    const-wide/16 v3, 0x0

    move-object/from16 v0, p0

    iput-wide v3, v0, Lcom/cerience/reader/app/PDFHandler;->lastUpdateTime:J

    .line 97
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_1

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getUseBitmapForProgress()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 98
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 99
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 101
    :cond_9
    const/4 v3, 0x3

    move/from16 v0, v27

    if-ne v0, v3, :cond_15

    .line 102
    const/16 v25, 0x0

    .line 103
    .local v25, "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    if-eqz v3, :cond_a

    .line 104
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v4, v4, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/cerience/reader/app/RecentDocuments;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;

    move-result-object v25

    .line 105
    if-eqz v25, :cond_a

    .line 106
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->pageNum:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderState;->getNumPages()I

    move-result v4

    if-le v3, v4, :cond_e

    .line 107
    const/16 v25, 0x0

    .line 117
    :cond_a
    :goto_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    if-eqz v3, :cond_b

    .line 118
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderState;->getNumPages()I

    move-result v6

    invoke-static {v4, v5, v6}, Lcom/cerience/reader/app/Bookmarks;->find(Landroid/content/Context;Ljava/lang/String;I)Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    move-result-object v4

    iput-object v4, v3, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .line 121
    :cond_b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-nez v3, :cond_d

    .line 123
    new-instance v17, Landroid/util/DisplayMetrics;

    invoke-direct/range {v17 .. v17}, Landroid/util/DisplayMetrics;-><init>()V

    .line 124
    .local v17, "dm":Landroid/util/DisplayMetrics;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    move-object/from16 v0, v17

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 125
    move-object/from16 v0, v17

    iget v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/16 v4, 0x4d0

    if-ne v3, v4, :cond_c

    .line 130
    const/16 v3, 0x500

    move-object/from16 v0, v17

    iput v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 132
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v29, v0

    new-instance v3, Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v4, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, v17

    iget v6, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    move-object/from16 v0, v17

    iget v7, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 133
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getScreenDPI()I

    move-result v8

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getScrollbarWH()I

    move-result v9

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v10, v4, Lcom/cerience/reader/app/RenderState;->rotation:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v11, v4, Lcom/cerience/reader/app/RenderState;->layout:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v12, v4, Lcom/cerience/reader/app/RenderState;->alignment:I

    .line 134
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getBackgroundColor()I

    move-result v13

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v14

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v14}, Lcom/cerience/reader/render/RenderContext;-><init>(Lcom/cerience/reader/render/PDFObserver;Lcom/cerience/reader/pdf/CpdfRender;IIIIIIIILandroid/graphics/drawable/Drawable;)V

    .line 132
    move-object/from16 v0, v29

    iput-object v3, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    .line 135
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/render/RenderContext;->setScreenSize(II)V

    .line 137
    .end local v17    # "dm":Landroid/util/DisplayMetrics;
    :cond_d
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    .line 139
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-lez v3, :cond_f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v0, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v22, v0

    .line 140
    .local v22, "pageNum":I
    :goto_2
    const/16 v28, 0x0

    .line 141
    .local v28, "zoomOffsetPt":Lcom/cerience/reader/render/XYPoint;
    const/16 v26, 0x1

    .line 144
    .local v26, "scrollToTopLeft":Z
    if-eqz v25, :cond_14

    .line 145
    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->pageNum:I

    move/from16 v22, v0

    .line 146
    move-object/from16 v0, v25

    iget-boolean v3, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->readMode:Z

    if-eqz v3, :cond_10

    .line 147
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 148
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, v25

    iget v4, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    .line 151
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->location:Lcom/cerience/reader/blocker/Location;

    const/4 v4, 0x7

    new-instance v5, Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, v25

    iget v6, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->xScroll:I

    move-object/from16 v0, v25

    iget v7, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->yScroll:I

    invoke-direct {v5, v6, v7}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lcom/cerience/reader/blocker/Location;->set(ILjava/lang/Object;I)V

    .line 169
    :goto_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    move/from16 v0, v22

    move-object/from16 v1, v28

    move/from16 v2, v26

    invoke-virtual {v3, v0, v1, v2, v4}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    goto/16 :goto_0

    .line 109
    .end local v22    # "pageNum":I
    .end local v26    # "scrollToTopLeft":Z
    .end local v28    # "zoomOffsetPt":Lcom/cerience/reader/render/XYPoint;
    :cond_e
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, v25

    iget v4, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->rotation:I

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->rotation:I

    goto/16 :goto_1

    .line 139
    :cond_f
    const/16 v22, 0x1

    goto :goto_2

    .line 153
    .restart local v22    # "pageNum":I
    .restart local v26    # "scrollToTopLeft":Z
    .restart local v28    # "zoomOffsetPt":Lcom/cerience/reader/render/XYPoint;
    :cond_10
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 155
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    if-nez v3, :cond_11

    .line 156
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x0

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    .line 163
    :goto_4
    new-instance v28, Lcom/cerience/reader/render/XYPoint;

    .end local v28    # "zoomOffsetPt":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->xScroll:I

    move-object/from16 v0, v25

    iget v4, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->yScroll:I

    move-object/from16 v0, v28

    invoke-direct {v0, v3, v4}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 164
    .restart local v28    # "zoomOffsetPt":Lcom/cerience/reader/render/XYPoint;
    const/16 v26, 0x0

    .line 166
    goto :goto_3

    .line 157
    :cond_11
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_12

    .line 158
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_4

    .line 159
    :cond_12
    move-object/from16 v0, v25

    iget v3, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_13

    .line 160
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x2

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_4

    .line 161
    :cond_13
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, v25

    iget v4, v0, Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;->viewLevel:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v5}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto :goto_4

    .line 167
    :cond_14
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getOrientationZoomLevel()I

    move-result v4

    iput v4, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    goto/16 :goto_3

    .line 170
    .end local v22    # "pageNum":I
    .end local v25    # "rdi":Lcom/cerience/reader/app/RecentDocuments$RecentDocumentInfo;
    .end local v26    # "scrollToTopLeft":Z
    .end local v28    # "zoomOffsetPt":Lcom/cerience/reader/render/XYPoint;
    :cond_15
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v3, :cond_1

    .line 171
    const/16 v3, 0xa

    move/from16 v0, v27

    if-ne v0, v3, :cond_17

    .line 172
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    .line 175
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v3, :cond_16

    .line 176
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 177
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 178
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 187
    :goto_5
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/TTSHelper;->isActive(Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 188
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderView;->ttsHelper:Lcom/cerience/reader/app/TTSHelper;

    invoke-virtual {v3}, Lcom/cerience/reader/app/TTSHelper;->next()V

    goto/16 :goto_0

    .line 182
    :cond_16
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->scrollToLocation()V

    .line 185
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->calcLinks()V

    goto :goto_5

    .line 190
    :cond_17
    const/16 v3, 0xf

    move/from16 v0, v27

    if-eq v0, v3, :cond_18

    .line 191
    const/16 v3, 0x9

    move/from16 v0, v27

    if-ne v0, v3, :cond_20

    .line 192
    :cond_18
    const/16 v3, 0xf

    move/from16 v0, v27

    if-ne v0, v3, :cond_19

    .line 193
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->pageFinished:Z

    .line 195
    :cond_19
    const/16 v3, 0x9

    move/from16 v0, v27

    if-ne v0, v3, :cond_1a

    .line 196
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->pageOptimized:Z

    .line 197
    :cond_1a
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->getObjs(I)Ljava/util/Vector;

    move-result-object v21

    .line 198
    .local v21, "objs":Ljava/util/Vector;
    if-nez v21, :cond_1e

    const/16 v20, 0x0

    .line 199
    .local v20, "numObjs":I
    :goto_6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->isPageBlank(I)Z

    move-result v3

    if-nez v3, :cond_1f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v3

    if-nez v3, :cond_1f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->pageOptimized:Z

    if-nez v3, :cond_1f

    const/16 v19, 0x0

    .line 203
    .local v19, "fullRedraw":Z
    :goto_7
    if-nez v19, :cond_1b

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v3}, Lcom/cerience/reader/render/RenderContext;->getLastNumObjs()I

    move-result v3

    move/from16 v0, v20

    if-le v0, v3, :cond_1c

    .line 204
    :cond_1b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move/from16 v0, v19

    invoke-virtual {v3, v0}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 205
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 207
    :cond_1c
    const/16 v3, 0xf

    move/from16 v0, v27

    if-ne v0, v3, :cond_1d

    .line 209
    new-instance v17, Landroid/util/DisplayMetrics;

    invoke-direct/range {v17 .. v17}, Landroid/util/DisplayMetrics;-><init>()V

    .line 210
    .restart local v17    # "dm":Landroid/util/DisplayMetrics;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    move-object/from16 v0, v17

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 211
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v5, v5, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v6, v6, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    .line 212
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v7, v7, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v8, v8, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v8, v8, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    move-object/from16 v0, v17

    iget v9, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    move-object/from16 v0, v17

    iget v10, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 213
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v11, v11, Lcom/cerience/reader/app/RenderState;->readMode:Z

    .line 211
    invoke-virtual/range {v3 .. v11}, Lcom/cerience/reader/pdf/CpdfRender;->setPdfPageZoom(IIIIIIIZ)V

    .line 215
    .end local v17    # "dm":Landroid/util/DisplayMetrics;
    :cond_1d
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->pageBlocked:Z

    if-nez v3, :cond_1

    .line 216
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v5, v5, Lcom/cerience/reader/app/RenderState;->readMode:Z

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->blockPdfPage(IZ)V

    goto/16 :goto_0

    .line 198
    .end local v19    # "fullRedraw":Z
    .end local v20    # "numObjs":I
    :cond_1e
    invoke-virtual/range {v21 .. v21}, Ljava/util/Vector;->size()I

    move-result v20

    goto/16 :goto_6

    .line 199
    .restart local v20    # "numObjs":I
    :cond_1f
    const/16 v19, 0x1

    goto/16 :goto_7

    .line 218
    .end local v20    # "numObjs":I
    .end local v21    # "objs":Ljava/util/Vector;
    :cond_20
    const/16 v3, 0x10

    move/from16 v0, v27

    if-ne v0, v3, :cond_22

    .line 220
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v3, v3, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v3, :cond_21

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move/from16 v0, v24

    invoke-virtual {v3, v0}, Lcom/cerience/reader/render/RenderContext;->isPageVisible(I)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 221
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 222
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 224
    :cond_21
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V

    goto/16 :goto_0

    .line 225
    :cond_22
    const/16 v3, 0xc

    move/from16 v0, v27

    if-ne v0, v3, :cond_23

    .line 226
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 227
    :cond_23
    const/16 v3, 0x11

    move/from16 v0, v27

    if-ne v0, v3, :cond_24

    .line 228
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/cerience/reader/app/RenderState;->pageLinkified:Z

    .line 229
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->calcLinks()V

    goto/16 :goto_0

    .line 230
    :cond_24
    const/16 v3, 0x12

    move/from16 v0, v27

    if-ne v0, v3, :cond_25

    .line 231
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 232
    :cond_25
    const/16 v3, 0x13

    move/from16 v0, v27

    if-ne v0, v3, :cond_1

    .line 233
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/RenderView;->updateSiblingViews(Z)V
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method public pdfCancelled()Z
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/cerience/reader/app/PDFHandler;->rs:Lcom/cerience/reader/app/RenderState;

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->docCancelled:Z

    .line 251
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pdfUpdate(II)V
    .locals 2
    .param p1, "status"    # I
    .param p2, "progressOrError"    # I

    .prologue
    .line 255
    iget-object v1, p0, Lcom/cerience/reader/app/PDFHandler;->rv:Lcom/cerience/reader/app/RenderView;

    if-eqz v1, :cond_0

    .line 259
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 260
    .local v0, "msg":Landroid/os/Message;
    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    .line 261
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 262
    iput p2, v0, Landroid/os/Message;->arg2:I

    .line 263
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/PDFHandler;->sendMessage(Landroid/os/Message;)Z

    .line 265
    .end local v0    # "msg":Landroid/os/Message;
    :cond_0
    return-void
.end method
