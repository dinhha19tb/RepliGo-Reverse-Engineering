.class Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "MicrosoftSkyDrive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive;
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

.field final synthetic this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0
    .param p2, "dir"    # Ljava/lang/String;
    .param p3, "operationListener"    # Lcom/cerience/reader/app/OperationListener;

    .prologue
    .line 598
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    .line 599
    iput-object p2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->dir:Ljava/lang/String;

    .line 600
    iput-object p3, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 601
    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
    .locals 32
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 605
    const/16 v16, 0x0

    .line 611
    .local v16, "fileItems":[Lcom/cerience/reader/app/FileItem;
    new-instance v14, Ljava/io/File;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->dir:Ljava/lang/String;

    invoke-direct {v14, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 612
    .local v14, "dirFile":Ljava/io/File;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/MicrosoftSkyDrive;->ctx:Landroid/content/Context;

    invoke-static {v2, v14}, Lcom/cerience/reader/app/Cache;->getFileList(Landroid/content/Context;Ljava/io/File;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v16

    .line 613
    const/4 v2, 0x1

    new-array v2, v2, [[Lcom/cerience/reader/app/FileItem;

    const/4 v3, 0x0

    aput-object v16, v2, v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->publishProgress([Ljava/lang/Object;)V

    .line 618
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->dir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 620
    .local v27, "remotePath":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    invoke-static {v2}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->access$0(Lcom/cerience/reader/app/MicrosoftSkyDrive;)Lcom/microsoft/live/LiveConnectClient;

    move-result-object v11

    .line 623
    .local v11, "client":Lcom/microsoft/live/LiveConnectClient;
    const-string v2, "/"

    move-object/from16 v0, v27

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 625
    const-string v2, "me/skydrive"

    invoke-virtual {v11, v2}, Lcom/microsoft/live/LiveConnectClient;->get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v28

    .line 626
    .local v28, "result":Lorg/json/JSONObject;
    const-string v2, "error"

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 630
    const v2, 0x7f040039

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    move-object/from16 v17, v16

    .line 723
    .end local v11    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v16    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .end local v27    # "remotePath":Ljava/lang/String;
    .end local v28    # "result":Lorg/json/JSONObject;
    .local v17, "fileItems":[Lcom/cerience/reader/app/FileItem;
    :goto_0
    return-object v17

    .line 633
    .end local v17    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v11    # "client":Lcom/microsoft/live/LiveConnectClient;
    .restart local v16    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v27    # "remotePath":Ljava/lang/String;
    .restart local v28    # "result":Lorg/json/JSONObject;
    :cond_0
    const-string v2, "id"

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 639
    .end local v28    # "result":Lorg/json/JSONObject;
    .local v19, "id":Ljava/lang/String;
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/files"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/microsoft/live/LiveConnectClient;->get(Ljava/lang/String;)Lcom/microsoft/live/LiveOperation;

    move-result-object v2

    invoke-virtual {v2}, Lcom/microsoft/live/LiveOperation;->getResult()Lorg/json/JSONObject;

    move-result-object v28

    .line 640
    .restart local v28    # "result":Lorg/json/JSONObject;
    const-string v2, "error"

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 644
    const v2, 0x7f040039

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    move-object/from16 v17, v16

    .line 645
    .end local v16    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v17    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    goto :goto_0

    .line 635
    .end local v17    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .end local v19    # "id":Ljava/lang/String;
    .end local v28    # "result":Lorg/json/JSONObject;
    .restart local v16    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/MicrosoftSkyDrive;->ctx:Landroid/content/Context;

    invoke-static {v2, v14}, Lcom/cerience/reader/app/Cache;->getParentFileId(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v19

    .restart local v19    # "id":Ljava/lang/String;
    goto :goto_1

    .line 647
    .restart local v28    # "result":Lorg/json/JSONObject;
    :cond_2
    new-instance v23, Ljava/util/ArrayList;

    invoke-direct/range {v23 .. v23}, Ljava/util/ArrayList;-><init>()V

    .line 648
    .local v23, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    const-string v2, "data"

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 649
    .local v12, "data":Lorg/json/JSONArray;
    const/16 v20, 0x0

    .local v20, "index":I
    :goto_2
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v2

    move/from16 v0, v20

    if-lt v0, v2, :cond_3

    .line 660
    invoke-virtual/range {v23 .. v23}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lorg/json/JSONObject;

    move-object/from16 v0, v23

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v18

    check-cast v18, [Lorg/json/JSONObject;

    .line 661
    .local v18, "files":[Lorg/json/JSONObject;
    new-instance v2, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask$1;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask$1;-><init>(Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;)V

    move-object/from16 v0, v18

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 685
    move-object/from16 v0, v18

    array-length v2, v0

    add-int/lit8 v2, v2, 0x1

    new-array v0, v2, [Lcom/cerience/reader/app/FileItem;

    move-object/from16 v16, v0

    .line 686
    const/4 v9, 0x0

    new-instance v2, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v3, v3, Lcom/cerience/reader/app/MicrosoftSkyDrive;->ctx:Landroid/content/Context;

    const v4, 0x7f0400ea

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 687
    const-wide/16 v4, -0x1

    const-wide/16 v6, -0x1

    const/4 v8, 0x3

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJI)V

    .line 686
    aput-object v2, v16, v9

    .line 688
    const/16 v20, 0x0

    :goto_3
    move-object/from16 v0, v18

    array-length v2, v0

    move/from16 v0, v20

    if-lt v0, v2, :cond_7

    .line 710
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/MicrosoftSkyDrive;->ctx:Landroid/content/Context;

    move-object/from16 v0, v16

    invoke-static {v2, v14, v0}, Lcom/cerience/reader/app/Cache;->prune(Landroid/content/Context;Ljava/io/File;[Lcom/cerience/reader/app/FileItem;)V

    .line 713
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v2, v2, Lcom/cerience/reader/app/MicrosoftSkyDrive;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, v16

    invoke-static {v2, v14, v3, v0, v1}, Lcom/cerience/reader/app/Cache;->storeFileList(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;)V

    .end local v11    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v12    # "data":Lorg/json/JSONArray;
    .end local v18    # "files":[Lorg/json/JSONObject;
    .end local v19    # "id":Ljava/lang/String;
    .end local v20    # "index":I
    .end local v23    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    .end local v27    # "remotePath":Ljava/lang/String;
    .end local v28    # "result":Lorg/json/JSONObject;
    :goto_4
    move-object/from16 v17, v16

    .line 723
    .end local v16    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v17    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    goto/16 :goto_0

    .line 650
    .end local v17    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v11    # "client":Lcom/microsoft/live/LiveConnectClient;
    .restart local v12    # "data":Lorg/json/JSONArray;
    .restart local v16    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v19    # "id":Ljava/lang/String;
    .restart local v20    # "index":I
    .restart local v23    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    .restart local v27    # "remotePath":Ljava/lang/String;
    .restart local v28    # "result":Lorg/json/JSONObject;
    :cond_3
    move/from16 v0, v20

    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v25

    .line 651
    .local v25, "obj":Lorg/json/JSONObject;
    const-string v2, "name"

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 652
    .local v24, "name":Ljava/lang/String;
    const-string v2, "type"

    move-object/from16 v0, v25

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    .line 653
    .local v30, "type":Ljava/lang/String;
    const-string v2, "file"

    move-object/from16 v0, v30

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".pdf"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 654
    :cond_4
    const-string v2, "folder"

    move-object/from16 v0, v30

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 655
    :cond_5
    move-object/from16 v0, v23

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 649
    :cond_6
    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_2

    .line 689
    .end local v24    # "name":Ljava/lang/String;
    .end local v25    # "obj":Lorg/json/JSONObject;
    .end local v30    # "type":Ljava/lang/String;
    .restart local v18    # "files":[Lorg/json/JSONObject;
    :cond_7
    aget-object v22, v18, v20

    .line 690
    .local v22, "jo":Lorg/json/JSONObject;
    const-string v2, "type"

    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "folder"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    .line 693
    .local v21, "isDir":Z
    move-object/from16 v26, v27

    .line 694
    .local v26, "path":Ljava/lang/String;
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    move-object/from16 v0, v26

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 695
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 697
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static/range {v26 .. v26}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "name"

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 700
    new-instance v29, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    move-object/from16 v0, v29

    invoke-direct {v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 701
    .local v29, "sdf":Ljava/text/SimpleDateFormat;
    const-string v2, "updated_time"

    move-object/from16 v0, v22

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v29

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v13

    .line 702
    .local v13, "date":Ljava/util/Date;
    add-int/lit8 v31, v20, 0x1

    new-instance v2, Lcom/cerience/reader/app/FileItem;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/app/MicrosoftSkyDrive;->getCachePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 703
    invoke-virtual {v13}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    .line 704
    if-eqz v21, :cond_9

    const-wide/16 v6, -0x1

    .line 705
    :goto_5
    if-eqz v21, :cond_a

    const/4 v8, 0x1

    .line 706
    :goto_6
    const-string v9, "id"

    move-object/from16 v0, v22

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V

    .line 702
    aput-object v2, v16, v31

    .line 688
    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_3

    .line 704
    :cond_9
    const-string v6, "size"

    move-object/from16 v0, v22

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J
    :try_end_0
    .catch Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result-wide v6

    goto :goto_5

    .line 705
    :cond_a
    const/4 v8, 0x2

    goto :goto_6

    .line 714
    .end local v11    # "client":Lcom/microsoft/live/LiveConnectClient;
    .end local v12    # "data":Lorg/json/JSONArray;
    .end local v13    # "date":Ljava/util/Date;
    .end local v18    # "files":[Lorg/json/JSONObject;
    .end local v19    # "id":Ljava/lang/String;
    .end local v20    # "index":I
    .end local v21    # "isDir":Z
    .end local v22    # "jo":Lorg/json/JSONObject;
    .end local v23    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    .end local v26    # "path":Ljava/lang/String;
    .end local v27    # "remotePath":Ljava/lang/String;
    .end local v28    # "result":Lorg/json/JSONObject;
    .end local v29    # "sdf":Ljava/text/SimpleDateFormat;
    :catch_0
    move-exception v15

    .line 715
    .local v15, "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    const v2, 0x7f040033

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    goto/16 :goto_4

    .line 716
    .end local v15    # "e":Lcom/cerience/reader/app/MicrosoftSkyDrive$AuthException;
    :catch_1
    move-exception v15

    .line 720
    .local v15, "e":Ljava/lang/Exception;
    const v2, 0x7f040039

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    .line 721
    invoke-virtual {v15}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_4
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->onPostExecute([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected onPostExecute([Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 728
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    .line 729
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->dir:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, p1, v2}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 730
    iget v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    const v1, 0x7f040033

    if-ne v0, v1, :cond_1

    .line 731
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->this$0:Lcom/cerience/reader/app/MicrosoftSkyDrive;

    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->intent:Landroid/content/Intent;

    iget v3, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    invoke-interface {v0, v1, v2, v3}, Lcom/cerience/reader/app/OperationListener;->onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V

    .line 736
    :cond_0
    :goto_0
    return-void

    .line 732
    :cond_1
    iget v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    if-eqz v0, :cond_0

    .line 733
    iget-object v0, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->err:I

    invoke-interface {v0, v1, v2}, Lcom/cerience/reader/app/OperationListener;->onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V

    goto :goto_0
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [[Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected varargs onProgressUpdate([[Lcom/cerience/reader/app/FileItem;)V
    .locals 4
    .param p1, "values"    # [[Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v3, 0x0

    .line 740
    aget-object v0, p1, v3

    .line 741
    .local v0, "fileItems":[Lcom/cerience/reader/app/FileItem;
    iget-object v1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->operationListener:Lcom/cerience/reader/app/OperationListener;

    iget-object v2, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->dir:Ljava/lang/String;

    invoke-interface {v1, v2, v0, v3}, Lcom/cerience/reader/app/OperationListener;->onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V

    .line 742
    return-void
.end method
