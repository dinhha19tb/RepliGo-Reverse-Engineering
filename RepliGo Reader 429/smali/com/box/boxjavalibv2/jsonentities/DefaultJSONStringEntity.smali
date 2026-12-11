.class public Lcom/box/boxjavalibv2/jsonentities/DefaultJSONStringEntity;
.super Lcom/box/boxjavalibv2/dao/BoxBase;
.source "DefaultJSONStringEntity.java"

# interfaces
.implements Lcom/box/boxjavalibv2/interfaces/IBoxJSONStringEntity;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxBase;-><init>()V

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
    .line 16
    invoke-interface {p1, p0}, Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;->convertBoxObjectToJSONStringQuietly(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
