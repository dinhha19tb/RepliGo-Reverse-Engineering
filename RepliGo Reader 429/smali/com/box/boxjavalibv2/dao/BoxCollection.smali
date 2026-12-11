.class public Lcom/box/boxjavalibv2/dao/BoxCollection;
.super Lcom/box/boxjavalibv2/dao/BoxObject;
.source "BoxCollection.java"


# static fields
.field public static final FIELD_ENTRIES:Ljava/lang/String; = "entries"

.field public static final FIELD_TOTAL_COUNT:Ljava/lang/String; = "total_count"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 15
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxCollection;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxCollection;

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/dao/BoxObject;)V

    .line 24
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 71
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 72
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

.method private setEntries(Ljava/util/ArrayList;)V
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "entries"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxTypedObject;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 50
    .local p1, "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/box/boxjavalibv2/dao/BoxTypedObject;>;"
    const-string v0, "entries"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollection;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 51
    return-void
.end method

.method private setTotalCount(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "totalCount"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "total_count"
    .end annotation

    .prologue
    .line 67
    const-string v0, "total_count"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollection;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 68
    return-void
.end method


# virtual methods
.method public getEntries()Ljava/util/ArrayList;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "entries"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/box/boxjavalibv2/dao/BoxTypedObject;",
            ">;"
        }
    .end annotation

    .prologue
    .line 41
    const-string v0, "entries"

    invoke-super {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxObject;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public getTotalCount()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "total_count"
    .end annotation

    .prologue
    .line 58
    const-string v0, "total_count"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxCollection;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method
