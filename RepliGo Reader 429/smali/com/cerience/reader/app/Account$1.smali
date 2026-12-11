.class Lcom/cerience/reader/app/Account$1;
.super Lcom/cerience/reader/app/SerialAsyncTask;
.source "Account.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Account;->remove(Lcom/cerience/reader/app/OperationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/cerience/reader/app/SerialAsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "[",
        "Lcom/cerience/reader/app/FileItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/Account;

.field private final synthetic val$operationListener:Lcom/cerience/reader/app/OperationListener;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Account;Lcom/cerience/reader/app/OperationListener;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Account$1;->this$0:Lcom/cerience/reader/app/Account;

    iput-object p2, p0, Lcom/cerience/reader/app/Account$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    .line 117
    invoke-direct {p0}, Lcom/cerience/reader/app/SerialAsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Account$1;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
    .locals 6
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 121
    const/4 v1, 0x0

    .line 122
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 123
    .local v3, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/io/File;>;"
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/cerience/reader/app/Account$1;->this$0:Lcom/cerience/reader/app/Account;

    iget-object v5, v5, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v3}, Lcom/cerience/reader/app/Cache;->getFiles(Ljava/io/File;Ljava/util/ArrayList;)V

    .line 124
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 125
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v1, v4, [Lcom/cerience/reader/app/FileItem;

    .line 126
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 132
    .end local v2    # "i":I
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/cerience/reader/app/Account$1;->this$0:Lcom/cerience/reader/app/Account;

    iget-object v4, v4, Lcom/cerience/reader/app/Account;->path:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 133
    .local v0, "cacheDir":Ljava/io/File;
    invoke-static {v0}, Lcom/cerience/reader/app/Device;->deleteDirectory(Ljava/io/File;)Z

    .line 135
    return-object v1

    .line 127
    .end local v0    # "cacheDir":Ljava/io/File;
    .restart local v2    # "i":I
    :cond_1
    new-instance v5, Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-direct {v5, v4}, Lcom/cerience/reader/app/FileItem;-><init>(Ljava/io/File;)V

    aput-object v5, v1, v2

    .line 126
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Account$1;->onPostExecute([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method protected onPostExecute([Lcom/cerience/reader/app/FileItem;)V
    .locals 1
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 141
    iget-object v0, p0, Lcom/cerience/reader/app/Account$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 142
    iget-object v0, p0, Lcom/cerience/reader/app/Account$1;->val$operationListener:Lcom/cerience/reader/app/OperationListener;

    invoke-interface {v0, p1}, Lcom/cerience/reader/app/OperationListener;->onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V

    .line 144
    :cond_0
    return-void
.end method
