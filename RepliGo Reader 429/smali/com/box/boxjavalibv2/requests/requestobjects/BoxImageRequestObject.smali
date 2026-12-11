.class public Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
.super Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;
.source "BoxImageRequestObject.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;-><init>()V

    .line 8
    return-void
.end method

.method public static pagePreviewRequestObject(IIIII)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 1
    .param p0, "page"    # I
    .param p1, "minWidth"    # I
    .param p2, "maxWidth"    # I
    .param p3, "minHeight"    # I
    .param p4, "maxHeight"    # I

    .prologue
    .line 27
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;-><init>()V

    invoke-virtual {v0, p0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->setPage(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->setMinHeight(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v0

    invoke-virtual {v0, p4}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->setMaxHeight(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->setMinWidth(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->setMaxWidth(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v0

    return-object v0
.end method

.method public static previewRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 1

    .prologue
    .line 36
    new-instance v0, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    invoke-direct {v0}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;-><init>()V

    return-object v0
.end method


# virtual methods
.method public setMaxHeight(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 2
    .param p1, "maxHeight"    # I

    .prologue
    .line 55
    const-string v0, "max_height"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 56
    return-object p0
.end method

.method public setMaxWidth(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 2
    .param p1, "maxWidth"    # I

    .prologue
    .line 45
    const-string v0, "max_width"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 46
    return-object p0
.end method

.method public setMinHeight(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 2
    .param p1, "minHeight"    # I

    .prologue
    .line 50
    const-string v0, "min_height"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 51
    return-object p0
.end method

.method public setMinWidth(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 2
    .param p1, "minWidth"    # I

    .prologue
    .line 40
    const-string v0, "min_width"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 41
    return-object p0
.end method

.method public setPage(I)Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;
    .locals 2
    .param p1, "page"    # I

    .prologue
    .line 60
    const-string v0, "page"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->addQueryParam(Ljava/lang/String;Ljava/lang/String;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    .line 61
    return-object p0
.end method
