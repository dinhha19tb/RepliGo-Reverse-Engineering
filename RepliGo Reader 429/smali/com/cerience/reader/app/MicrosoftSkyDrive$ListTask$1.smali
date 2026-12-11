.class Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask$1;
.super Ljava/lang/Object;
.source "MicrosoftSkyDrive.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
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
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask$1;->this$1:Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask;

    .line 661
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/MicrosoftSkyDrive$ListTask$1;->compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result v0

    return v0
.end method

.method public compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 9
    .param p1, "jo1"    # Lorg/json/JSONObject;
    .param p2, "jo2"    # Lorg/json/JSONObject;

    .prologue
    const/4 v8, 0x0

    .line 664
    const-string v6, "type"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "folder"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 665
    .local v1, "isDir1":Z
    const-string v6, "type"

    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "folder"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 666
    .local v2, "isDir2":Z
    if-eqz v1, :cond_0

    if-nez v2, :cond_0

    .line 667
    const/4 v5, -0x1

    .line 680
    :goto_0
    return v5

    .line 668
    :cond_0
    if-nez v1, :cond_1

    if-eqz v2, :cond_1

    .line 669
    const/4 v5, 0x1

    goto :goto_0

    .line 671
    :cond_1
    const-string v6, "name"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 672
    .local v3, "name1":Ljava/lang/String;
    const-string v6, "name"

    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 673
    .local v4, "name2":Ljava/lang/String;
    const-string v6, ".pdf"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, ".pdf"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 674
    const-string v6, ".pdf"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    .line 675
    .local v0, "extLength":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v0

    invoke-virtual {v3, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 676
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    .line 677
    .local v5, "retVal":I
    goto :goto_0

    .line 678
    .end local v0    # "extLength":I
    .end local v5    # "retVal":I
    :cond_2
    invoke-virtual {v3, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    .restart local v5    # "retVal":I
    goto :goto_0
.end method
