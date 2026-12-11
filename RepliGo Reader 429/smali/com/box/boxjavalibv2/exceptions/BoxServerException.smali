.class public Lcom/box/boxjavalibv2/exceptions/BoxServerException;
.super Lcom/box/restclientv2/exceptions/BoxSDKException;
.source "BoxServerException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private customMessage:Ljava/lang/String;

.field private error:Lcom/box/boxjavalibv2/dao/BoxServerError;

.field private statusCode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/box/restclientv2/exceptions/BoxSDKException;-><init>()V

    .line 21
    return-void
.end method

.method public constructor <init>(Lcom/box/boxjavalibv2/dao/BoxServerError;)V
    .locals 1
    .param p1, "error"    # Lcom/box/boxjavalibv2/dao/BoxServerError;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/box/restclientv2/exceptions/BoxSDKException;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->error:Lcom/box/boxjavalibv2/dao/BoxServerError;

    .line 44
    invoke-virtual {p1}, Lcom/box/boxjavalibv2/dao/BoxServerError;->getStatus()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->statusCode:I

    .line 45
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "customMessage"    # Ljava/lang/String;
    .param p2, "statusCode"    # I

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/box/restclientv2/exceptions/BoxSDKException;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->customMessage:Ljava/lang/String;

    .line 33
    iput p2, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->statusCode:I

    .line 34
    return-void
.end method


# virtual methods
.method public getCustomMessage()Ljava/lang/String;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->customMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getError()Lcom/box/boxjavalibv2/dao/BoxServerError;
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->error:Lcom/box/boxjavalibv2/dao/BoxServerError;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    .prologue
    .line 67
    iget v0, p0, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->statusCode:I

    return v0
.end method
