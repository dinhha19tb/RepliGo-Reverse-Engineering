.class public Lcom/box/boxjavalibv2/responseparsers/BoxObjectResponseParser;
.super Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;
.source "BoxObjectResponseParser.java"


# direct methods
.method public constructor <init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V
    .locals 0
    .param p1, "cls"    # Ljava/lang/Class;
    .param p2, "parser"    # Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;

    .prologue
    .line 23
    invoke-direct {p0, p1, p2}, Lcom/box/restclientv2/responseparsers/DefaultBoxJSONResponseParser;-><init>(Ljava/lang/Class;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    .line 24
    return-void
.end method
