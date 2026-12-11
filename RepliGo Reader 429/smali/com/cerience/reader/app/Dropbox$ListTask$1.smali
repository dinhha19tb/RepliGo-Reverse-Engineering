.class Lcom/cerience/reader/app/Dropbox$ListTask$1;
.super Ljava/lang/Object;
.source "Dropbox.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Dropbox$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/dropbox/client2/DropboxAPI$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/Dropbox$ListTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Dropbox$ListTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Dropbox$ListTask$1;->this$1:Lcom/cerience/reader/app/Dropbox$ListTask;

    .line 682
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/dropbox/client2/DropboxAPI$Entry;Lcom/dropbox/client2/DropboxAPI$Entry;)I
    .locals 8

    .prologue
    .local p1, "e1":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    .local p2, "e2":Lcom/dropbox/client2/DropboxAPI$Entry;, "Lcom/dropbox/client2/DropboxAPI$Entry;"
    const/4 v7, 0x0

    .line 685
    iget-boolean v1, p1, Lcom/dropbox/client2/DropboxAPI$Entry;->isDir:Z

    .line 686
    .local v1, "isDir1":Z
    iget-boolean v2, p2, Lcom/dropbox/client2/DropboxAPI$Entry;->isDir:Z

    .line 687
    .local v2, "isDir2":Z
    if-eqz v1, :cond_0

    if-nez v2, :cond_0

    .line 688
    const/4 v3, -0x1

    .line 700
    :goto_0
    return v3

    .line 689
    :cond_0
    if-nez v1, :cond_1

    if-eqz v2, :cond_1

    .line 690
    const/4 v3, 0x1

    goto :goto_0

    .line 692
    :cond_1
    invoke-virtual {p1}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".pdf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 693
    invoke-virtual {p2}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".pdf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 694
    const-string v4, ".pdf"

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    .line 695
    .local v0, "extLength":I
    invoke-virtual {p1}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-virtual {v4, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 696
    invoke-virtual {p2}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v0

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    .line 697
    .local v3, "retVal":I
    goto :goto_0

    .line 698
    .end local v0    # "extLength":I
    .end local v3    # "retVal":I
    :cond_2
    invoke-virtual {p1}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Lcom/dropbox/client2/DropboxAPI$Entry;->fileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    .restart local v3    # "retVal":I
    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/dropbox/client2/DropboxAPI$Entry;

    check-cast p2, Lcom/dropbox/client2/DropboxAPI$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/Dropbox$ListTask$1;->compare(Lcom/dropbox/client2/DropboxAPI$Entry;Lcom/dropbox/client2/DropboxAPI$Entry;)I

    move-result v0

    return v0
.end method
