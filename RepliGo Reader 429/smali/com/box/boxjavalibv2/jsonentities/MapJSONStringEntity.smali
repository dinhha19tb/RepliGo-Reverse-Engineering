.class public Lcom/box/boxjavalibv2/jsonentities/MapJSONStringEntity;
.super Ljava/util/LinkedHashMap;
.source "MapJSONStringEntity.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;",
        "Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-void
.end method


# virtual methods
.method public toJSONString(Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)Ljava/lang/String;
    .locals 1
    .param p1, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/boxjavalibv2/exceptions/BoxJSONException;
        }
    .end annotation

    .prologue
    .line 18
    invoke-interface {p1, p0}, Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;->convertBoxObjectToJSONStringQuietly(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
