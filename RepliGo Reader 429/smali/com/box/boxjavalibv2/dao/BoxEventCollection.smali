.class public Lcom/box/boxjavalibv2/dao/BoxEventCollection;
.super Lcom/box/boxjavalibv2/dao/BoxCollection;
.source "BoxEventCollection.java"


# static fields
.field public static final FIELD_CHUNK_SIZE:Ljava/lang/String; = "chunk_size"

.field public static final FIELD_NEXT_STREAM_POSITION:Ljava/lang/String; = "next_stream_position"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxCollection;-><init>()V

    .line 14
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxEventCollection;)V
    .locals 0
    .param p1, "obj"    # Lcom/box/boxjavalibv2/dao/BoxEventCollection;

    .prologue
    .line 22
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollection;-><init>(Lcom/box/boxjavalibv2/dao/BoxCollection;)V

    .line 23
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V
    .locals 0
    .param p1, "in"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;

    .prologue
    .line 69
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollection;-><init>(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;)V

    .line 70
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
    .line 31
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-direct {p0, p1}, Lcom/box/boxjavalibv2/dao/BoxCollection;-><init>(Ljava/util/Map;)V

    .line 32
    return-void
.end method

.method private setChunkSize(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "chunkSize"    # Ljava/lang/Integer;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "chunk_size"
    .end annotation

    .prologue
    .line 48
    const-string v0, "chunk_size"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxEventCollection;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 49
    return-void
.end method

.method private setNextStreamPosition(Ljava/lang/Long;)V
    .locals 1
    .param p1, "nextStreamPosition"    # Ljava/lang/Long;
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "next_stream_position"
    .end annotation

    .prologue
    .line 65
    const-string v0, "next_stream_position"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/dao/BoxEventCollection;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 66
    return-void
.end method


# virtual methods
.method public getChunkSize()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "chunk_size"
    .end annotation

    .prologue
    .line 39
    const-string v0, "chunk_size"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxEventCollection;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public getNextStreamPosition()Ljava/lang/Long;
    .locals 1
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "next_stream_position"
    .end annotation

    .prologue
    .line 56
    const-string v0, "next_stream_position"

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/BoxEventCollection;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method
