.class Lcom/cerience/reader/app/Dropbox$ListTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Dropbox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Dropbox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ListTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/app/SerialAsyncTask",
        "<",
        "Ljava/lang/Void;",
        "[",
        "Lcom/cerience/reader/app/FileItem;",
        "[",
        "Lcom/cerience/reader/app/FileItem;",
        ">;"
    }
.end annotation


# instance fields
.field private dir:Ljava/lang/String;

.field private err:I

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/Dropbox;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Dropbox;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "dir"    # Ljava/lang/String;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 648
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 649
    iput-object p2, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->dir:Ljava/lang/String;

    .line 650
    iput-object p3, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 651
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
    .locals 20
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 656
    const/16 v16, 0x0

    .line 662
    .local v16, "fileItems":[Lcom/cerience/reader/app/FileItem;
    new-instance v12, Ljava/io/File;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->dir:Ljava/lang/String;

    invoke-direct {v12, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 663
    .local v12, "dirFile":Ljava/io/File;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v1, v1, Lcom/cerience/reader/app/Dropbox;->ctx:Landroid/content/Context;

    invoke-static {v1, v12}, Lcom/cerience/reader/app/Cache;->getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v16

    .line 664
    const/4 v1, 0x1

    new-array v1, v1, [[Lcom/cerience/reader/app/FileItem;

    const/4 v3, 0x0

    aput-object v16, v1, v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/Dropbox$ListTask;->publishProgress([Ljava/lang/Object;)V

    .line 668
    :try_start_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->dir:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/cerience/reader/app/Dropbox;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 669
    .local v2, "remotePath":Ljava/lang/String;
    invoke-static {v12}, Lcom/cerience/reader/app/Cache;->getFileListHash(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 670
    .local v4, "hash":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    invoke-static {v1}, Lcom/cerience/reader/app/Dropbox;->access$0(Lcom/cerience/reader/app/Dropbox;)Lcom/dropbox/client2/DropboxAPI;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/dropbox/client2/DropboxAPI;->metadata(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)Lcom/dropbox/client2/DropboxAPI$Entry;

    move-result-object v15

    .line 673
    .local v15, "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    .line 674
    .local v19, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/dropbox/client2/DropboxAPI$Entry;>;"
    iget-object v1, v15, Lcom/dropbox/client2/DropboxAPI$Entry;->contents:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 681
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lcom/dropbox/client2/DropboxAPI$Entry;

    move-object/from16 v0, v19

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v17

    check-cast v17, [Lcom/dropbox/client2/DropboxAPI$Entry;

    .line 682
    .local v17, "files":[Lcom/dropbox/client2/DropboxAPI$Entry;
    new-instance v1, Lcom/cerience/reader/app/Dropbox$ListTask$1;

    move-object/from16 v0, p0

    invoke-direct {v1, v0}, Lcom/cerience/reader/app/Dropbox$ListTask$1;-><init>(Lcom/cerience/reader/app/Dropbox$ListTask;)V

    move-object/from16 v0, v17

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 705
    move-object/from16 v0, v17

    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v0, v1, [Lcom/cerience/reader/app/FileItem;

    move-object/from16 v16, v0

    .line 706
    const/4 v1, 0x0

    new-instance v5, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v3, v3, Lcom/cerience/reader/app/Dropbox;->ctx:Landroid/content/Context;

    const v6, 0x7f0400ea

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 707
    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    const/4 v11, 0x3

    invoke-direct/range {v5 .. v11}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 706
    aput-object v5, v16, v1

    .line 708
    const/16 v18, 0x0

    .local v18, "index":I
    :goto_1
    move-object/from16 v0, v17

    array-length v1, v0

    move/from16 v0, v18

    if-lt v0, v1, :cond_4

    .line 717
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v1, v1, Lcom/cerience/reader/app/Dropbox;->ctx:Landroid/content/Context;

    move-object/from16 v0, v16

    invoke-static {v1, v12, v0}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;Ljava/io/File;[Lcom/cerience/reader/app/FileItem;)V

    .line 720
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v1, v1, Lcom/cerience/reader/app/Dropbox;->ctx:Landroid/content/Context;

    iget-object v3, v15, Lcom/dropbox/client2/DropboxAPI$Entry;->hash:Ljava/lang/String;

    const/4 v5, 0x0

    move-object/from16 v0, v16

    invoke-static {v1, v12, v3, v5, v0}, Lcom/cerience/reader/app/Cache;->storeFileList(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;)V

    .line 739
    .end local v2    # "remotePath":Ljava/lang/String;
    .end local v4    # "hash":Ljava/lang/String;
    .end local v15    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v17    # "files":[Lcom/dropbox/client2/DropboxAPI$Entry;
    .end local v18    # "index":I
    .end local v19    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/dropbox/client2/DropboxAPI$Entry;>;"
    :cond_1
    :goto_2
    return-object v16

    .line 674
    .restart local v2    # "remotePath":Ljava/lang/String;
    .restart local v4    # "hash":Ljava/lang/String;
    .restart local v15    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .restart local v19    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/dropbox/client2/DropboxAPI$Entry;>;"
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/dropbox/client2/DropboxAPI$Entry;

    .line 675
    .local v14, "ent":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    iget-boolean v3, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->isDeleted:Z

    if-nez v3, :cond_0

    iget-boolean v3, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->isDir:Z

    if-nez v3, :cond_3

    invoke-virtual {v14}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v5, ".pdf"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 676
    :cond_3
    move-object/from16 v0, v19

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/dropbox/client2/exception/DropboxServerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_0 .. :try_end_0} :catch_2

    goto/16 :goto_0

    .line 721
    .end local v2    # "remotePath":Ljava/lang/String;
    .end local v4    # "hash":Ljava/lang/String;
    .end local v14    # "ent":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v15    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v19    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/dropbox/client2/DropboxAPI$Entry;>;"
    :catch_0
    move-exception v13

    .line 726
    .local v13, "e":Lcom/dropbox/client2/exception/DropboxServerException;
    iget v1, v13, Lcom/dropbox/client2/exception/DropboxServerException;->error:I

    const/16 v3, 0x130

    if-eq v1, v3, :cond_1

    .line 727
    const v1, 0x7f040039

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    .line 728
    invoke-virtual {v13}, Lcom/dropbox/client2/exception/DropboxServerException;->printStackTrace()V

    goto :goto_2

    .line 709
    .end local v13    # "e":Lcom/dropbox/client2/exception/DropboxServerException;
    .restart local v2    # "remotePath":Ljava/lang/String;
    .restart local v4    # "hash":Ljava/lang/String;
    .restart local v15    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .restart local v17    # "files":[Lcom/dropbox/client2/DropboxAPI$Entry;
    .restart local v18    # "index":I
    .restart local v19    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/dropbox/client2/DropboxAPI$Entry;>;"
    :cond_4
    :try_start_1
    aget-object v14, v17, v18

    .line 710
    .restart local v14    # "ent":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    add-int/lit8 v1, v18, 0x1

    new-instance v5, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget-object v6, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->path:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lcom/cerience/reader/app/Dropbox;->getCachePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 711
    iget-object v3, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->modified:Ljava/lang/String;

    invoke-static {v3}, Lcom/dropbox/client2/RESTUtility;->parseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    .line 712
    iget-boolean v3, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->isDir:Z

    if-eqz v3, :cond_5

    const-wide/16 v9, -0x1

    .line 713
    :goto_3
    iget-boolean v3, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->isDir:Z

    if-eqz v3, :cond_6

    const/4 v11, 0x1

    :goto_4
    invoke-direct/range {v5 .. v11}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 710
    aput-object v5, v16, v1

    .line 708
    add-int/lit8 v18, v18, 0x1

    goto/16 :goto_1

    .line 712
    :cond_5
    iget-wide v9, v14, Lcom/dropbox/client2/DropboxAPI$Entry;->bytes:J
    :try_end_1
    .catch Lcom/dropbox/client2/exception/DropboxServerException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/dropbox/client2/exception/DropboxUnlinkedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/dropbox/client2/exception/DropboxException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_3

    .line 713
    :cond_6
    const/4 v11, 0x2

    goto :goto_4

    .line 730
    .end local v2    # "remotePath":Ljava/lang/String;
    .end local v4    # "hash":Ljava/lang/String;
    .end local v14    # "ent":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v15    # "entry":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .end local v17    # "files":[Lcom/dropbox/client2/DropboxAPI$Entry;
    .end local v18    # "index":I
    .end local v19    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/dropbox/client2/DropboxAPI$Entry;>;"
    :catch_1
    move-exception v13

    .line 731
    .local v13, "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    const v1, 0x7f040033

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    goto :goto_2

    .line 732
    .end local v13    # "e":Lcom/dropbox/client2/exception/DropboxUnlinkedException;
    :catch_2
    move-exception v13

    .line 736
    .local v13, "e":Lcom/dropbox/client2/exception/DropboxException;
    const v1, 0x7f040039

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    .line 737
    invoke-virtual {v13}, Lcom/dropbox/client2/exception/DropboxException;->printStackTrace()V

    goto :goto_2
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$ListTask;->onPostExecute([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected onPostExecute([Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v3, 0x0

    .line 744
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 745
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->dir:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 746
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_1

    .line 747
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->this$0:Lcom/cerience/reader/app/Dropbox;

    iget v2, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    .line 752
    :cond_0
    :goto_0
    return-void

    .line 748
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    if-eqz v0, :cond_0

    .line 749
    iget-object v0, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [[Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Dropbox$ListTask;->onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected varargs onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "values"    # [[Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v3, 0x0

    .line 756
    aget-object v0, p1, v3

    .line 757
    .local v0, "fileItems":[Lcom/cerience/reader/app/FileItem;
    iget-object v1, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/Dropbox$ListTask;->dir:Ljava/lang/String;

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 758
    return-void
.end method
