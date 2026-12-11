.class public Lcom/box/boxjavalibv2/dao/BoxPreview;
.super Lcom/box/boxjavalibv2/dao/BoxObject;
.source "BoxPreview.java"


# static fields
.field public static final MAX_HEIGHT:Ljava/lang/String; = "max_height"

.field public static final MAX_WIDTH:Ljava/lang/String; = "max_width"

.field public static final MIN_HEIGHT:Ljava/lang/String; = "min_height"

.field public static final MIN_WIDTH:Ljava/lang/String; = "min_width"

.field public static final PAGE:Ljava/lang/String; = "page"


# instance fields
.field private content:Ljava/io/InputStream;

.field private firstPage:I

.field private lastPage:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x1

    .line 11
    invoke-direct {p0}, Lcom/box/boxjavalibv2/dao/BoxObject;-><init>()V

    .line 19
    iput v0, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->firstPage:I

    .line 20
    iput v0, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->lastPage:I

    .line 11
    return-void
.end method


# virtual methods
.method public getContent()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/box/restclientv2/exceptions/BoxRestException;
        }
    .end annotation

    .prologue
    .line 67
    iget-object v0, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->content:Ljava/io/InputStream;

    return-object v0
.end method

.method public getFirstPage()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 38
    iget v0, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->firstPage:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getLastPage()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 57
    iget v0, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->lastPage:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getNumPages()Ljava/lang/Integer;
    .locals 2

    .prologue
    .line 76
    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxPreview;->getLastPage()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Lcom/box/boxjavalibv2/dao/BoxPreview;->getFirstPage()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public setContent(Ljava/io/InputStream;)V
    .locals 0
    .param p1, "content"    # Ljava/io/InputStream;

    .prologue
    .line 86
    iput-object p1, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->content:Ljava/io/InputStream;

    .line 87
    return-void
.end method

.method public setFirstPage(Ljava/lang/Integer;)V
    .locals 1
    .param p1, "firstPage"    # Ljava/lang/Integer;

    .prologue
    .line 29
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->firstPage:I

    .line 30
    return-void
.end method

.method public setLastPage(I)V
    .locals 0
    .param p1, "lastPage"    # I

    .prologue
    .line 48
    iput p1, p0, Lcom/box/boxjavalibv2/dao/BoxPreview;->lastPage:I

    .line 49
    return-void
.end method

.method public writeToParcel(Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;I)V
    .locals 2
    .param p1, "parcelWrapper"    # Lcom/box/boxjavalibv2/interfaces/IBoxParcelWrapper;
    .param p2, "flags"    # I

    .prologue
    .line 91
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Writing Preview to parcel is not supported!"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
