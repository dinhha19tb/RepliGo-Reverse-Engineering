.class Lcom/cerience/reader/app/Box$ListTask$1;
.super Ljava/lang/Object;
.source "Box.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/Box$ListTask;->doInBackground([Ljava/lang/Void;)[Lcom/cerience/reader/app/FileItem;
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
        "Lcom/box/boxjavalibv2/dao/BoxTypedObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/Box$ListTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/Box$ListTask;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/Box$ListTask$1;->this$1:Lcom/cerience/reader/app/Box$ListTask;

    .line 701
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/box/boxjavalibv2/dao/BoxTypedObject;Lcom/box/boxjavalibv2/dao/BoxTypedObject;)I
    .locals 9
    .param p1, "bto1"    # Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .param p2, "bto2"    # Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    .prologue
    const/4 v8, 0x0

    .line 704
    instance-of v1, p1, Lcom/box/boxjavalibv2/dao/BoxFolder;

    .line 705
    .local v1, "isDir1":Z
    instance-of v2, p2, Lcom/box/boxjavalibv2/dao/BoxFolder;

    .line 706
    .local v2, "isDir2":Z
    if-eqz v1, :cond_0

    if-nez v2, :cond_0

    .line 707
    const/4 v5, -0x1

    .line 720
    .end local p1    # "bto1":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .end local p2    # "bto2":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    :goto_0
    return v5

    .line 708
    .restart local p1    # "bto1":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    .restart local p2    # "bto2":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    :cond_0
    if-nez v1, :cond_1

    if-eqz v2, :cond_1

    .line 709
    const/4 v5, 0x1

    goto :goto_0

    .line 711
    :cond_1
    check-cast p1, Lcom/box/boxjavalibv2/dao/BoxItem;

    .end local p1    # "bto1":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    invoke-virtual {p1}, Lcom/box/boxjavalibv2/dao/BoxItem;->getName()Ljava/lang/String;

    move-result-object v3

    .line 712
    .local v3, "name1":Ljava/lang/String;
    check-cast p2, Lcom/box/boxjavalibv2/dao/BoxItem;

    .end local p2    # "bto2":Lcom/box/boxjavalibv2/dao/BoxTypedObject;
    invoke-virtual {p2}, Lcom/box/boxjavalibv2/dao/BoxItem;->getName()Ljava/lang/String;

    move-result-object v4

    .line 713
    .local v4, "name2":Ljava/lang/String;
    const-string v6, ".pdf"

    invoke-virtual {v3, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, ".pdf"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 714
    const-string v6, ".pdf"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    .line 715
    .local v0, "extLength":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v0

    invoke-virtual {v3, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 716
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    .line 717
    .local v5, "retVal":I
    goto :goto_0

    .line 718
    .end local v0    # "extLength":I
    .end local v5    # "retVal":I
    :cond_2
    invoke-virtual {v3, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    .restart local v5    # "retVal":I
    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    check-cast p2, Lcom/box/boxjavalibv2/dao/BoxTypedObject;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/Box$ListTask$1;->compare(Lcom/box/boxjavalibv2/dao/BoxTypedObject;Lcom/box/boxjavalibv2/dao/BoxTypedObject;)I

    move-result v0

    return v0
.end method
