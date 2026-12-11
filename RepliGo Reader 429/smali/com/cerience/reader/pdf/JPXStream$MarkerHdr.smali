.class Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MarkerHdr"
.end annotation


# instance fields
.field segLen:I

.field segType:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segType:I

    .line 54
    iput v0, p0, Lcom/cerience/reader/pdf/JPXStream$MarkerHdr;->segLen:I

    .line 55
    return-void
.end method
