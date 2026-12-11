.class Lcom/cerience/reader/app/GoogleDrive$ListTask$1;
.super Ljava/lang/Object;
.source "GoogleDrive.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/GoogleDrive$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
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
        "Lcom/google/api/services/drive/model/File;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/GoogleDrive$ListTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/GoogleDrive$ListTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/GoogleDrive$ListTask$1;->this$1:Lcom/cerience/reader/app/GoogleDrive$ListTask;

    .line 783
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/google/api/services/drive/model/File;Lcom/google/api/services/drive/model/File;)I
    .locals 8
    .param p1, "f1"    # Lcom/google/api/services/drive/model/File;
    .param p2, "f2"    # Lcom/google/api/services/drive/model/File;

    .prologue
    const/4 v7, 0x0

    .line 786
    invoke-virtual {p1}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "application/vnd.google-apps.folder"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 787
    .local v1, "isDir1":Z
    invoke-virtual {p2}, Lcom/google/api/services/drive/model/File;->getMimeType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "application/vnd.google-apps.folder"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    .line 788
    .local v2, "isDir2":Z
    if-eqz v1, :cond_1

    if-nez v2, :cond_1

    .line 789
    const/4 v3, -0x1

    .line 808
    :cond_0
    :goto_0
    return v3

    .line 790
    :cond_1
    if-nez v1, :cond_2

    if-eqz v2, :cond_2

    .line 791
    const/4 v3, 0x1

    goto :goto_0

    .line 793
    :cond_2
    invoke-virtual {p1}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".pdf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 794
    invoke-virtual {p2}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".pdf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 795
    const-string v4, ".pdf"

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    .line 796
    .local v0, "extLength":I
    invoke-virtual {p1}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-virtual {v4, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 797
    invoke-virtual {p2}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v0

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    .line 801
    .end local v0    # "extLength":I
    .local v3, "retVal":I
    :goto_1
    if-nez v3, :cond_0

    .line 804
    invoke-virtual {p1}, Lcom/google/api/services/drive/model/File;->getModifiedDate()Lcom/google/api/client/util/DateTime;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/api/client/util/DateTime;->getValue()J

    move-result-wide v4

    invoke-virtual {p2}, Lcom/google/api/services/drive/model/File;->getModifiedDate()Lcom/google/api/client/util/DateTime;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/api/client/util/DateTime;->getValue()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-gez v4, :cond_4

    .line 805
    const/4 v3, -0x1

    goto :goto_0

    .line 799
    .end local v3    # "retVal":I
    :cond_3
    invoke-virtual {p1}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Lcom/google/api/services/drive/model/File;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    .restart local v3    # "retVal":I
    goto :goto_1

    .line 806
    :cond_4
    const/4 v3, 0x1

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/google/api/services/drive/model/File;

    check-cast p2, Lcom/google/api/services/drive/model/File;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/GoogleDrive$ListTask$1;->compare(Lcom/google/api/services/drive/model/File;Lcom/google/api/services/drive/model/File;)I

    move-result v0

    return v0
.end method
