.class Lcom/cerience/reader/app/Box$ListTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Box.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/Box;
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

.field final synthetic this$0:Lcom/cerience/reader/app/Box;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/Box;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "dir"    # Ljava/lang/String;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 649
    iput-object p1, p0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 650
    iput-object p2, p0, Lcom/cerience/reader/app/Box$ListTask;->dir:Ljava/lang/String;

    .line 651
    iput-object p3, p0, Lcom/cerience/reader/app/Box$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 652
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
    .locals 31
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 657
    const/16 v16, 0x0

    .line 663
    .local v16, "fileItems":[Lcom/cerience/reader/app/FileItem;
    new-instance v14, Ljava/io/File;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->dir:Ljava/lang/String;

    invoke-direct {v14, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 664
    .local v14, "dirFile":Ljava/io/File;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    iget-object v2, v2, Lcom/cerience/reader/app/Box;->ctx:Landroid/content/Context;

    invoke-static {v2, v14}, Lcom/cerience/reader/app/Cache;->getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v16

    .line 665
    const/4 v2, 0x1

    new-array v2, v2, [[Lcom/cerience/reader/app/FileItem;

    const/4 v3, 0x0

    aput-object v16, v2, v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/Box$ListTask;->publishProgress([Ljava/lang/Object;)V

    .line 670
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/Box$ListTask;->dir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/Box;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 671
    .local v26, "remotePath":Ljava/lang/String;
    const-string v2, "/"

    move-object/from16 v0, v26

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 673
    const-string v17, "0"

    .line 679
    .local v17, "folderId":Ljava/lang/String;
    :goto_0
    const/16 v2, 0x3e8

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->getFolderItemsRequestObject(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v27

    .line 680
    .local v27, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    const-string v2, "name"

    move-object/from16 v0, v27

    invoke-virtual {v0, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 681
    const-string v2, "modified_at"

    move-object/from16 v0, v27

    invoke-virtual {v0, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 682
    const-string v2, "size"

    move-object/from16 v0, v27

    invoke-virtual {v0, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->addField(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 683
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v2}, Lcom/cerience/reader/app/Box;->access$0(Lcom/cerience/reader/app/Box;)Lcom/box/boxandroidlibv2/BoxAndroidClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFoldersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    move-result-object v2

    move-object/from16 v0, v17

    move-object/from16 v1, v27

    invoke-virtual {v2, v0, v1}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;->getFolderItems(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)Lcom/box/boxjavalibv2/dao/BoxCollection;

    move-result-object v12

    .line 684
    .local v12, "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    invoke-virtual {v12}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v22

    .line 687
    .local v22, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    invoke-virtual/range {v22 .. v22}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v21

    .local v21, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    :cond_0
    :goto_1
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 700
    invoke-virtual/range {v22 .. v22}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v24

    check-cast v24, [Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .line 701
    .local v24, "objs":[Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    new-instance v2, Lcom/cerience/reader/app/Box$ListTask$1;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Lcom/cerience/reader/app/Box$ListTask$1;-><init>(Lcom/cerience/reader/app/Box$ListTask;)V

    move-object/from16 v0, v24

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 725
    const/16 v18, 0x0

    .line 726
    .local v18, "index":I
    move-object/from16 v0, v24

    array-length v2, v0

    add-int/lit8 v2, v2, 0x1

    new-array v0, v2, [Lcom/cerience/reader/app/FileItem;

    move-object/from16 v16, v0

    .line 727
    add-int/lit8 v19, v18, 0x1

    .end local v18    # "index":I
    .local v19, "index":I
    new-instance v2, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    iget-object v3, v3, Lcom/cerience/reader/app/Box;->ctx:Landroid/content/Context;

    const v4, 0x7f0400ea

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 728
    const-wide/16 v4, -0x1

    const-wide/16 v6, -0x1

    const/4 v8, 0x3

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 727
    aput-object v2, v16, v18

    .line 729
    move-object/from16 v0, v24

    array-length v0, v0

    move/from16 v30, v0

    const/4 v2, 0x0

    move/from16 v29, v2

    :goto_2
    move/from16 v0, v29

    move/from16 v1, v30

    if-lt v0, v1, :cond_4

    .line 750
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    iget-object v2, v2, Lcom/cerience/reader/app/Box;->ctx:Landroid/content/Context;

    move-object/from16 v0, v16

    invoke-static {v2, v14, v0}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;Ljava/io/File;[Lcom/cerience/reader/app/FileItem;)V

    .line 753
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    iget-object v2, v2, Lcom/cerience/reader/app/Box;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, v16

    invoke-static {v2, v14, v3, v4, v0}, Lcom/cerience/reader/app/Cache;->storeFileList(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;)V

    .line 767
    .end local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .end local v17    # "folderId":Ljava/lang/String;
    .end local v19    # "index":I
    .end local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v24    # "objs":[Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .end local v26    # "remotePath":Ljava/lang/String;
    .end local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :goto_3
    return-object v16

    .line 675
    .restart local v26    # "remotePath":Ljava/lang/String;
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    iget-object v2, v2, Lcom/cerience/reader/app/Box;->ctx:Landroid/content/Context;

    invoke-static {v2, v14}, Lcom/cerience/reader/app/Cache;->getParentFileId(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v17

    .restart local v17    # "folderId":Ljava/lang/String;
    goto/16 :goto_0

    .line 688
    .restart local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .restart local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .restart local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .restart local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :cond_2
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .line 689
    .local v23, "obj":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    move-object/from16 v0, v23

    instance-of v2, v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    if-eqz v2, :cond_3

    .line 690
    move-object/from16 v0, v23

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    move-object v11, v0

    .line 691
    .local v11, "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    invoke-virtual {v11}, Lcom/box/boxjavalibv2/dao/BoxFile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".pdf"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 692
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_1

    .line 754
    .end local v11    # "boxFile":Lcom/box/boxjavalibv2/dao/BoxFile;
    .end local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .end local v17    # "folderId":Ljava/lang/String;
    .end local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v23    # "obj":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .end local v26    # "remotePath":Ljava/lang/String;
    .end local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :catch_0
    move-exception v15

    .line 755
    .local v15, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    const v2, 0x7f040033

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    .line 756
    invoke-virtual {v15}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->printStackTrace()V

    goto :goto_3

    .line 694
    .end local v15    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    .restart local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .restart local v17    # "folderId":Ljava/lang/String;
    .restart local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .restart local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .restart local v23    # "obj":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .restart local v26    # "remotePath":Ljava/lang/String;
    .restart local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :cond_3
    :try_start_1
    move-object/from16 v0, v23

    instance-of v2, v0, Lcom/box/boxjavalibv2/dao/BoxFolder;

    if-nez v2, :cond_0

    .line 695
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->remove()V
    :try_end_1
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_1

    .line 757
    .end local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .end local v17    # "folderId":Ljava/lang/String;
    .end local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v23    # "obj":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .end local v26    # "remotePath":Ljava/lang/String;
    .end local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :catch_1
    move-exception v15

    .line 761
    .local v15, "e":Ljava/lang/Exception;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    invoke-static {v2}, Lcom/cerience/reader/app/Box;->access$1(Lcom/cerience/reader/app/Box;)Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v2

    if-nez v2, :cond_8

    .line 762
    const v2, 0x7f040033

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    .line 764
    :goto_4
    invoke-virtual {v15}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    .line 729
    .end local v15    # "e":Ljava/lang/Exception;
    .restart local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .restart local v17    # "folderId":Ljava/lang/String;
    .restart local v19    # "index":I
    .restart local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .restart local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .restart local v24    # "objs":[Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .restart local v26    # "remotePath":Ljava/lang/String;
    .restart local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    :cond_4
    :try_start_2
    aget-object v23, v24, v29

    .line 730
    .restart local v23    # "obj":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    move-object/from16 v0, v23

    instance-of v0, v0, Lcom/box/boxjavalibv2/dao/BoxFolder;

    move/from16 v20, v0

    .line 733
    .local v20, "isDir":Z
    move-object/from16 v25, v26

    .line 734
    .local v25, "path":Ljava/lang/String;
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 735
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v25 .. v25}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 737
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static/range {v25 .. v25}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v23

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxItem;

    move-object v2, v0

    invoke-virtual {v2}, Lcom/box/boxjavalibv2/dao/BoxItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 740
    new-instance v28, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    move-object/from16 v0, v28

    invoke-direct {v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 741
    .local v28, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual/range {v23 .. v23}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;->getModifiedAt()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v13

    .line 742
    .local v13, "date":Ljava/util/Date;
    add-int/lit8 v18, v19, 0x1

    .end local v19    # "index":I
    .restart local v18    # "index":I
    new-instance v2, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    move-object/from16 v0, v25

    invoke-virtual {v3, v0}, Lcom/cerience/reader/app/Box;->getCachePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 743
    invoke-virtual {v13}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    .line 744
    if-eqz v20, :cond_6

    const-wide/16 v6, -0x1

    .line 745
    :goto_5
    if-eqz v20, :cond_7

    const/4 v8, 0x1

    .line 746
    :goto_6
    invoke-virtual/range {v23 .. v23}, Lcom/box/boxjavalibv2/dao/BoxTypedObject;->getId()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V

    .line 742
    aput-object v2, v16, v19

    .line 729
    add-int/lit8 v2, v29, 0x1

    move/from16 v29, v2

    move/from16 v19, v18

    .end local v18    # "index":I
    .restart local v19    # "index":I
    goto/16 :goto_2

    .line 744
    .end local v19    # "index":I
    .restart local v18    # "index":I
    :cond_6
    move-object/from16 v0, v23

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxFile;

    move-object v6, v0

    invoke-virtual {v6}, Lcom/box/boxjavalibv2/dao/BoxFile;->getSize()Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Double;->longValue()J
    :try_end_2
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-result-wide v6

    goto :goto_5

    .line 745
    :cond_7
    const/4 v8, 0x2

    goto :goto_6

    .line 763
    .end local v12    # "coll":Lcom/box/boxjavalibv2/dao/BoxCollection;
    .end local v13    # "date":Ljava/util/Date;
    .end local v17    # "folderId":Ljava/lang/String;
    .end local v18    # "index":I
    .end local v20    # "isDir":Z
    .end local v21    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    .end local v23    # "obj":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .end local v24    # "objs":[Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .end local v25    # "path":Ljava/lang/String;
    .end local v26    # "remotePath":Ljava/lang/String;
    .end local v27    # "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;
    .end local v28    # "sdf":Ljava/text/SimpleDateFormat;
    .restart local v15    # "e":Ljava/lang/Exception;
    :cond_8
    const v2, 0x7f040039

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    goto/16 :goto_4
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$ListTask;->onPostExecute([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected onPostExecute([Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v3, 0x0

    .line 772
    iget-object v0, p0, Lcom/cerience/reader/app/Box$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 773
    iget-object v0, p0, Lcom/cerience/reader/app/Box$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$ListTask;->dir:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 774
    iget v0, p0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_1

    .line 775
    iget-object v0, p0, Lcom/cerience/reader/app/Box$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/Box$ListTask;->this$0:Lcom/cerience/reader/app/Box;

    iget v2, p0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    invoke-interface {v0, v1, v3, v2}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    .line 780
    :cond_0
    :goto_0
    return-void

    .line 776
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    if-eqz v0, :cond_0

    .line 777
    iget-object v0, p0, Lcom/cerience/reader/app/Box$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget v1, p0, Lcom/cerience/reader/app/Box$ListTask;->err:I

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [[Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Box$ListTask;->onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected varargs onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "values"    # [[Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v3, 0x0

    .line 784
    aget-object v0, p1, v3

    .line 785
    .local v0, "fileItems":[Lcom/cerience/reader/app/FileItem;
    iget-object v1, p0, Lcom/cerience/reader/app/Box$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/Box$ListTask;->dir:Ljava/lang/String;

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 786
    return-void
.end method
