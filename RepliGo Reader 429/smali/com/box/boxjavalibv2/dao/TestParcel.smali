.class public Lcom/box/boxjavalibv2/dao/TestParcel;
.super Ljava/lang/Object;
.source "TestParcel.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;


# instance fields
.field private final container:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    .line 10
    return-void
.end method


# virtual methods
.method public initParcel()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 89
    new-array v0, v2, [Z

    const/4 v1, 0x0

    aput-boolean v2, v0, v1

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/TestParcel;->writeBooleanArray([Z)V

    .line 90
    return-void
.end method

.method public isNull()Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 82
    new-array v0, v2, [Z

    .line 83
    .local v0, "isNotNull":[Z
    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/TestParcel;->readBooleanArray([Z)V

    .line 84
    aget-boolean v3, v0, v1

    if-eqz v3, :cond_0

    :goto_0
    return v1

    :cond_0
    move v1, v2

    goto :goto_0
.end method

.method public readBooleanArray([Z)V
    .locals 4
    .param p1, "val"    # [Z

    .prologue
    .line 62
    iget-object v2, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Z

    .line 63
    .local v1, "read":[Z
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v2, p1

    if-lt v0, v2, :cond_0

    .line 66
    return-void

    .line 64
    :cond_0
    aget-boolean v2, v1, v0

    aput-boolean v2, p1, v0

    .line 63
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public readDouble()D
    .locals 2

    .prologue
    .line 99
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public readInt()I
    .locals 2

    .prologue
    .line 70
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public readLong()J
    .locals 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public readMap(Ljava/util/Map;)V
    .locals 3
    .param p1, "map"    # Ljava/util/Map;

    .prologue
    .line 76
    iget-object v1, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 77
    .local v0, "m":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 78
    return-void
.end method

.method public readString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 52
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public writeBooleanArray([Z)V
    .locals 1
    .param p1, "val"    # [Z

    .prologue
    .line 26
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    return-void
.end method

.method public writeDouble(D)V
    .locals 2
    .param p1, "value"    # D

    .prologue
    .line 94
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    return-void
.end method

.method public writeInt(I)V
    .locals 2
    .param p1, "val"    # I

    .prologue
    .line 31
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    return-void
.end method

.method public writeLong(J)V
    .locals 2
    .param p1, "value"    # J

    .prologue
    .line 21
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    return-void
.end method

.method public writeMap(Ljava/util/Map;)V
    .locals 1
    .param p1, "map"    # Ljava/util/Map;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    return-void
.end method

.method public writeParcelable(Lcom/box/boxjavalibv2/interfaces/IBoxParcelable;I)V
    .locals 1
    .param p1, "val"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelable;
    .param p2, "flags"    # I

    .prologue
    .line 42
    if-nez p1, :cond_0

    .line 43
    const/4 v0, 0x1

    new-array v0, v0, [Z

    invoke-virtual {p0, v0}, Lcom/box/boxjavalibv2/dao/TestParcel;->writeBooleanArray([Z)V

    .line 48
    :goto_0
    return-void

    .line 46
    :cond_0
    invoke-interface {p1, p0, p2}, Lcom/box/boxjavalibv2/interfaces/IBoxParcelable;->writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V

    goto :goto_0
.end method

.method public writeString(Ljava/lang/String;)V
    .locals 1
    .param p1, "string"    # Ljava/lang/String;

    .prologue
    .line 16
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/TestParcel;->container:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    return-void
.end method
