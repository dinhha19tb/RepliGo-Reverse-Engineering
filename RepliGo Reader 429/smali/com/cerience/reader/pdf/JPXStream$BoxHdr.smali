.class Lcom/cerience/reader/pdf/JPXStream$BoxHdr;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BoxHdr"
.end annotation


# instance fields
.field boxType:I

.field dataLen:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->boxType:I

    .line 41
    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream$BoxHdr;->dataLen:I

    .line 42
    return-void
.end method
