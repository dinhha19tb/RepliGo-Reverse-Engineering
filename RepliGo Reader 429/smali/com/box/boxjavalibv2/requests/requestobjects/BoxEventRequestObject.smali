.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;
.source "BoxEventRequestObject.java"


# static fields
.field public static final STREAM_POSITION_NOW:I = -0x1

.field public static final STREAM_TYPE_ALL:Ljava/lang/String; = "all"

.field public static final STREAM_TYPE_CHANGES:Ljava/lang/String; = "changes"

.field public static final STREAM_TYPE_SYNC:Ljava/lang/String; = "sync"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxItemRequestObject;-><init>()V

    .line 12
    return-void
.end method

.method public static getEventsRequestObject(J)Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;
    .locals 3
    .param p0, "streamPosition"    # J

    .prologue
    .line 23
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;-><init>()V

    .line 24
    .local v0, "req":Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;
    const-wide/16 v1, -0x1

    cmp-long v1, p0, v1

    if-nez v1, :cond_0

    .line 25
    const-string v1, "stream_position"

    const-string v2, "now"

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 30
    :goto_0
    return-object v0

    .line 28
    :cond_0
    const-string v1, "stream_position"

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    goto :goto_0
.end method


# virtual methods
.method public setLimit(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;
    .locals 2
    .param p1, "limit"    # I

    .prologue
    .line 53
    const-string v0, "limit"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 54
    return-object p0
.end method

.method public setStreamType(Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;
    .locals 1
    .param p1, "streamType"    # Ljava/lang/String;

    .prologue
    .line 41
    const-string v0, "stream_type"

    invoke-virtual {p0, v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxEventRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 42
    return-object p0
.end method
