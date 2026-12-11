.class Lcom/cerience/reader/app/GoogleDrive$ListTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "GoogleDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/GoogleDrive;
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

.field private intent:Landroid/content/Intent;

.field private operationListener:Lcom/cerience/reader/app/OperationListener;

.field final synthetic this$0:Lcom/cerience/reader/app/GoogleDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/GoogleDrive;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "dir"    # Ljava/lang/String;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 716
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 717
    iput-object p2, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->dir:Ljava/lang/String;

    .line 718
    iput-object p3, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 719
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
    .locals 29
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 723
    const/16 v17, 0x0

    .line 729
    .local v17, "fileItems":[Lcom/cerience/reader/app/FileItem;
    new-instance v11, Ljava/io/File;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->dir:Ljava/lang/String;

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 730
    .local v11, "dirFile":Ljava/io/File;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    invoke-static {v2, v11}, Lcom/cerience/reader/app/Cache;->getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v17

    .line 731
    const/4 v2, 0x1

    new-array v2, v2, [[Lcom/cerience/reader/app/FileItem;

    const/4 v3, 0x0

    aput-object v17, v2, v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/GoogleDrive$ListTask;->publishProgress([Ljava/lang/Object;)V

    .line 735
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->dir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/GoogleDrive;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 738
    .local v25, "remotePath":Ljava/lang/String;
    const-string v2, "/"

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 740
    const-string v19, "root"

    .line 745
    .local v19, "id":Ljava/lang/String;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' in parents"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 753
    .local v24, "query":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " AND "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 754
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "trashed=false"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 755
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " AND "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 756
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 757
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "mimeType=\'application/pdf\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 758
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " OR "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 759
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "mimeType=\'application/vnd.google-apps.folder\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 760
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 763
    new-instance v22, Ljava/util/ArrayList;

    invoke-direct/range {v22 .. v22}, Ljava/util/ArrayList;-><init>()V

    .line 764
    .local v22, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/google/api/services/drive/model/File;>;"
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v3, v3, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/cerience/reader/app/GoogleDrive;->access$0(Lcom/cerience/reader/app/GoogleDrive;Landroid/content/Context;)Lcom/google/api/services/drive/Drive;

    move-result-object v12

    .line 765
    .local v12, "drive":Lcom/google/api/services/drive/Drive;
    invoke-virtual {v12}, Lcom/google/api/services/drive/Drive;->files()Lcom/google/api/services/drive/Drive$Files;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/api/services/drive/Drive$Files;->list()Lcom/google/api/services/drive/Drive$Files$List;

    move-result-object v26

    .line 766
    .local v26, "request":Lcom/google/api/services/drive/Drive$Files$List;
    const-string v2, "items(downloadUrl,fileSize,id,mimeType,modifiedDate,title),nextPageToken"

    move-object/from16 v0, v26

    invoke-virtual {v0, v2}, Lcom/google/api/services/drive/Drive$Files$List;->setFields(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$List;

    .line 767
    move-object/from16 v0, v26

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/google/api/services/drive/Drive$Files$List;->setQ(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$List;

    .line 769
    :cond_0
    invoke-virtual/range {v26 .. v26}, Lcom/google/api/services/drive/Drive$Files$List;->execute()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/google/api/services/drive/model/FileList;

    .line 770
    .local v18, "files":Lcom/google/api/services/drive/model/FileList;
    invoke-virtual/range {v18 .. v18}, Lcom/google/api/services/drive/model/FileList;->getItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 777
    invoke-virtual/range {v18 .. v18}, Lcom/google/api/services/drive/model/FileList;->getNextPageToken()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v26

    invoke-virtual {v0, v2}, Lcom/google/api/services/drive/Drive$Files$List;->setPageToken(Ljava/lang/String;)Lcom/google/api/services/drive/Drive$Files$List;

    .line 778
    invoke-virtual/range {v26 .. v26}, Lcom/google/api/services/drive/Drive$Files$List;->getPageToken()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual/range {v26 .. v26}, Lcom/google/api/services/drive/Drive$Files$List;->getPageToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    .line 768
    if-gtz v2, :cond_0

    .line 782
    :cond_2
    invoke-virtual/range {v22 .. v22}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/google/api/services/drive/model/File;

    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v18

    .end local v18    # "files":Lcom/google/api/services/drive/model/FileList;
    check-cast v18, [Lcom/google/api/services/drive/model/File;

    .line 783
    .local v18, "files":[Lcom/google/api/services/drive/model/File;
    new-instance v2, Lcom/cerience/reader/app/GoogleDrive$ListTask$1;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Lcom/cerience/reader/app/GoogleDrive$ListTask$1;-><init>(Lcom/cerience/reader/app/GoogleDrive$ListTask;)V

    move-object/from16 v0, v18

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 813
    move-object/from16 v0, v18

    array-length v2, v0

    add-int/lit8 v2, v2, 0x1

    new-array v0, v2, [Lcom/cerience/reader/app/FileItem;

    move-object/from16 v17, v0

    .line 814
    const/4 v9, 0x0

    new-instance v2, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v3, v3, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    const v4, 0x7f0400ea

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 815
    const-wide/16 v4, -0x1

    const-wide/16 v6, -0x1

    const/4 v8, 0x3

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 814
    aput-object v2, v17, v9

    .line 816
    const/4 v13, 0x0

    .line 817
    .local v13, "dupCounter":I
    const/16 v20, 0x0

    .local v20, "index":I
    :goto_2
    move-object/from16 v0, v18

    array-length v2, v0

    move/from16 v0, v20

    if-lt v0, v2, :cond_5

    .line 858
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    move-object/from16 v0, v17

    invoke-static {v2, v11, v0}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;Ljava/io/File;[Lcom/cerience/reader/app/FileItem;)V

    .line 861
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, v17

    invoke-static {v2, v11, v3, v4, v0}, Lcom/cerience/reader/app/Cache;->storeFileList(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;)V

    .line 878
    .end local v12    # "drive":Lcom/google/api/services/drive/Drive;
    .end local v13    # "dupCounter":I
    .end local v18    # "files":[Lcom/google/api/services/drive/model/File;
    .end local v19    # "id":Ljava/lang/String;
    .end local v20    # "index":I
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/google/api/services/drive/model/File;>;"
    .end local v24    # "query":Ljava/lang/String;
    .end local v25    # "remotePath":Ljava/lang/String;
    .end local v26    # "request":Lcom/google/api/services/drive/Drive$Files$List;
    :goto_3
    return-object v17

    .line 742
    .restart local v25    # "remotePath":Ljava/lang/String;
    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/GoogleDrive;->ctx:Landroid/content/Context;

    invoke-static {v2, v11}, Lcom/cerience/reader/app/Cache;->getParentFileId(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v19

    .restart local v19    # "id":Ljava/lang/String;
    goto/16 :goto_0

    .line 770
    .restart local v12    # "drive":Lcom/google/api/services/drive/Drive;
    .local v18, "files":Lcom/google/api/services/drive/model/FileList;
    .restart local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/google/api/services/drive/model/File;>;"
    .restart local v24    # "query":Ljava/lang/String;
    .restart local v26    # "request":Lcom/google/api/services/drive/Drive$Files$List;
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lcom/google/api/services/drive/model/File;

    .line 773
    .local v16, "file":Lcom/google/api/services/drive/model/File;
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 774
    move-object/from16 v0, v22

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    goto/16 :goto_1

    .line 862
    .end local v12    # "drive":Lcom/google/api/services/drive/Drive;
    .end local v16    # "file":Lcom/google/api/services/drive/model/File;
    .end local v18    # "files":Lcom/google/api/services/drive/model/FileList;
    .end local v19    # "id":Ljava/lang/String;
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/google/api/services/drive/model/File;>;"
    .end local v24    # "query":Ljava/lang/String;
    .end local v25    # "remotePath":Ljava/lang/String;
    .end local v26    # "request":Lcom/google/api/services/drive/Drive$Files$List;
    :catch_0
    move-exception v14

    .line 863
    .local v14, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    const v2, 0x7f040033

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    .line 864
    invoke-virtual {v14}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;->getIntent()Landroid/content/Intent;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->intent:Landroid/content/Intent;

    goto :goto_3

    .line 818
    .end local v14    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException;
    .restart local v12    # "drive":Lcom/google/api/services/drive/Drive;
    .restart local v13    # "dupCounter":I
    .local v18, "files":[Lcom/google/api/services/drive/model/File;
    .restart local v19    # "id":Ljava/lang/String;
    .restart local v20    # "index":I
    .restart local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/google/api/services/drive/model/File;>;"
    .restart local v24    # "query":Ljava/lang/String;
    .restart local v25    # "remotePath":Ljava/lang/String;
    .restart local v26    # "request":Lcom/google/api/services/drive/Drive$Files$List;
    :cond_5
    :try_start_1
    aget-object v16, v18, v20

    .line 819
    .restart local v16    # "file":Lcom/google/api/services/drive/model/File;
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "application/vnd.google-apps.folder"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    .line 822
    .local v21, "isDir":Z
    move-object/from16 v23, v25

    .line 823
    .local v23, "path":Ljava/lang/String;
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    move-object/from16 v0, v23

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 824
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v23 .. v23}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 826
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v23 .. v23}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 829
    const/4 v2, 0x1

    move/from16 v0, v20

    if-le v0, v2, :cond_7

    .line 830
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v20, -0x1

    aget-object v3, v18, v3

    invoke-virtual {v3}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 831
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v20, -0x1

    aget-object v3, v18, v3

    invoke-virtual {v3}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 833
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v13, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    .line 834
    .local v27, "suffix":Ljava/lang/String;
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "application/pdf"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 835
    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".pdf"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 836
    const-string v2, ".pdf"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v15

    .line 837
    .local v15, "extLength":I
    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v15

    move-object/from16 v0, v23

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 838
    move-object/from16 v0, v27

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v15

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 837
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 842
    .end local v15    # "extLength":I
    :goto_4
    add-int/lit8 v13, v13, 0x1

    .line 849
    .end local v27    # "suffix":Ljava/lang/String;
    :cond_7
    :goto_5
    add-int/lit8 v28, v20, 0x1

    new-instance v2, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    move-object/from16 v0, v23

    invoke-virtual {v3, v0}, Lcom/cerience/reader/app/GoogleDrive;->getCachePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 850
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getModifiedDate()Lcom/google/api/client/util/DateTime;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/api/client/util/DateTime;->getValue()J

    move-result-wide v4

    .line 851
    if-eqz v21, :cond_a

    const-wide/16 v6, -0x1

    .line 852
    :goto_6
    if-eqz v21, :cond_b

    const/4 v8, 0x1

    .line 853
    :goto_7
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getId()Ljava/lang/String;

    move-result-object v9

    .line 854
    if-eqz v21, :cond_c

    const/4 v10, 0x0

    :goto_8
    invoke-direct/range {v2 .. v10}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V

    .line 849
    aput-object v2, v17, v28

    .line 817
    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_2

    .line 840
    .restart local v27    # "suffix":Ljava/lang/String;
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v23 .. v23}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v27

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    goto :goto_4

    .line 844
    .end local v27    # "suffix":Ljava/lang/String;
    :cond_9
    const/4 v13, 0x0

    goto :goto_5

    .line 851
    :cond_a
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getFileSize()Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_6

    .line 852
    :cond_b
    const/4 v8, 0x2

    goto :goto_7

    .line 854
    :cond_c
    invoke-virtual/range {v16 .. v16}, Lcom/google/api/services/drive/model/File;->getDownloadUrl()Ljava/lang/String;
    :try_end_1
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v10

    goto :goto_8

    .line 865
    .end local v12    # "drive":Lcom/google/api/services/drive/Drive;
    .end local v13    # "dupCounter":I
    .end local v16    # "file":Lcom/google/api/services/drive/model/File;
    .end local v18    # "files":[Lcom/google/api/services/drive/model/File;
    .end local v19    # "id":Ljava/lang/String;
    .end local v20    # "index":I
    .end local v21    # "isDir":Z
    .end local v22    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/google/api/services/drive/model/File;>;"
    .end local v23    # "path":Ljava/lang/String;
    .end local v24    # "query":Ljava/lang/String;
    .end local v25    # "remotePath":Ljava/lang/String;
    .end local v26    # "request":Lcom/google/api/services/drive/Drive$Files$List;
    :catch_1
    move-exception v14

    .line 869
    .local v14, "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    const v2, 0x7f040039

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    .line 870
    invoke-virtual {v14}, Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;->printStackTrace()V

    goto/16 :goto_3

    .line 871
    .end local v14    # "e":Lcom/google/api/client/googleapis/extensions/android/gms/auth/GoogleAuthIOException;
    :catch_2
    move-exception v14

    .line 875
    .local v14, "e":Ljava/io/IOException;
    const v2, 0x7f040039

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    .line 876
    invoke-virtual {v14}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_3
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$ListTask;->onPostExecute([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected onPostExecute([Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 883
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 884
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->dir:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 885
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_1

    .line 886
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->this$0:Lcom/cerience/reader/app/GoogleDrive;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->intent:Landroid/content/Intent;

    iget v3, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    .line 891
    :cond_0
    :goto_0
    return-void

    .line 887
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    if-eqz v0, :cond_0

    .line 888
    iget-object v0, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->err:I

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [[Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/GoogleDrive$ListTask;->onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected varargs onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "values"    # [[Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v3, 0x0

    .line 895
    aget-object v0, p1, v3

    .line 896
    .local v0, "fileItems":[Lcom/cerience/reader/app/FileItem;
    iget-object v1, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask;->dir:Ljava/lang/String;

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 897
    return-void
.end method
