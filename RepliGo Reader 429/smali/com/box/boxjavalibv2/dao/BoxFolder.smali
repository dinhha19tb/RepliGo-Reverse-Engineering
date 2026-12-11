.class public Lcom/box/boxjavalibv2/dao/BoxFolder;
.super Lcom/box/boxjavalibv2/dao/BoxItem;
.source "BoxFolder.java"


# static fields
.field public static final FIELD_FOLDER_UPLOAD_EMAIL:Ljava/lang/String; = "folder_upload_email"

.field public static final FIELD_HAS_COLLABORATIONS:Ljava/lang/String; = "has_collaborations"

.field public static final FIELD_ITEM_COLLECTION:Ljava/lang/String; = "item_collection"


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>()V

    .line 21
    sget-object v0, Lcom/box/boxjavalibv2/dao/BoxResourceType;->FOLDER:Lcom/box/boxjavalibv2/dao/BoxResourceType;

    invoke-virtual {v0}, Lcom/box/boxjavalibv2/dao/BoxResourceType;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFolder;->setType(Ljava/lang/String;)V

    .line 22
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxFolder;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxFolder;

    .prologue
    .line 30
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>(Lcom/box/boxjavalibv2/dao/BoxItem;)V

    .line 31
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 110
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 111
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 39
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxItem;-><init>(Ljava/util/Map;)V

    .line 40
    return-void
.end method


# virtual methods
.method public getFolderUploadEmail()Lcom/box/boxjavalibv2/dao/BoxEmail;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "folder_upload_email"
    .end annotation

    .prologue
    .line 49
    const-string v0, "folder_upload_email"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFolder;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxEmail;

    return-object v0
.end method

.method public getItemCollection()Lcom/box/boxjavalibv2/dao/BoxCollection;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item_collection"
    .end annotation

    .prologue
    .line 69
    const-string v0, "item_collection"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFolder;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    return-object v0
.end method

.method public hasCollaborations()Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "has_collaborations"
    .end annotation

    .prologue
    .line 90
    const-string v0, "has_collaborations"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxFolder;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public hasCollaborations(Z)Z
    .locals 1
    .param p1, "defaultValue"    # Z

    .prologue
    .line 94
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxFolder;->hasCollaborations()Ljava/lang/Boolean;

    move-result-object v0

    .line 95
    .local v0, "hasCollabs":Ljava/lang/Boolean;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .end local p1    # "defaultValue":Z
    :cond_0
    return p1
.end method

.method protected setFolderUploadEmail(Lcom/box/boxjavalibv2/dao/BoxEmail;)V
    .locals 1
    .param p1, "folderUploadEmail"    # Lcom/box/boxjavalibv2/dao/BoxEmail;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "folder_upload_email"
    .end annotation

    .prologue
    .line 59
    const-string v0, "folder_upload_email"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFolder;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 60
    return-void
.end method

.method protected setHasCollaborations(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "hasCollaborations"    # Ljava/lang/Boolean;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "has_collaborations"
    .end annotation

    .prologue
    .line 106
    const-string v0, "has_collaborations"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFolder;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    return-void
.end method

.method protected setItemCollection(Lcom/box/boxjavalibv2/dao/BoxCollection;)V
    .locals 1
    .param p1, "itemCollection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item_collection"
    .end annotation

    .prologue
    .line 80
    const-string v0, "item_collection"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxFolder;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 81
    return-void
.end method
