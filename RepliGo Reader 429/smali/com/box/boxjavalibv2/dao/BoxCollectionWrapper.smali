.class public Lcom/box/boxjavalibv2/dao/BoxCollectionWrapper;
.super Lcom/box/boxjavalibv2/dao/BoxObject;
.source "BoxCollectionWrapper.java"


# static fields
.field public static final FIELD_ITEM_COLLECTION:Ljava/lang/String; = "item_collection"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 15
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxCollectionWrapper;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxCollectionWrapper;

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxObject;)V

    .line 24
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
    .line 32
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Ljava/util/Map;)V

    .line 33
    return-void
.end method

.method private setItemCollection(Lcom/box/boxjavalibv2/dao/BoxCollection;)V
    .locals 1
    .param p1, "itemCollection"    # Lcom/box/boxjavalibv2/dao/BoxCollection;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item_collection"
    .end annotation

    .prologue
    .line 53
    const-string v0, "item_collection"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollectionWrapper;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 54
    return-void
.end method


# virtual methods
.method public getItemCollection()Lcom/box/boxjavalibv2/dao/BoxCollection;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item_collection"
    .end annotation

    .prologue
    .line 42
    const-string v0, "item_collection"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollectionWrapper;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/box/boxjavalibv2/dao/BoxCollection;

    return-object v0
.end method
