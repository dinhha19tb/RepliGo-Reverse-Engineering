.class Lcom/cerience/reader/pdf/JPXStream$JPXSubband;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPXSubband"
.end annotation


# instance fields
.field cbs:[Lcom/cerience/reader/pdf/JPXStream$JPXCodeBlock;

.field inclusion:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;

.field maxTTLevel:I

.field nXCBs:I

.field nYCBs:I

.field x0:I

.field x1:I

.field y0:I

.field y1:I

.field zeroBitPlane:[Lcom/cerience/reader/pdf/JPXStream$JPXTagTreeNode;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/JPXStream$JPXSubband;)V
    .locals 0

    .prologue
    .line 331
    invoke-direct {p0}, Lcom/cerience/reader/pdf/JPXStream$JPXSubband;-><init>()V

    return-void
.end method
