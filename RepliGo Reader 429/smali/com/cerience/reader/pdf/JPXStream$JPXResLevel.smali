.class Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPXResLevel"
.end annotation


# instance fields
.field bx0:[I

.field bx1:[I

.field by0:[I

.field by1:[I

.field precinctHeight:I

.field precinctWidth:I

.field precincts:[Lcom/cerience/reader/pdf/JPXStream$JPXPrecinct;

.field x0:I

.field x1:I

.field y0:I

.field y1:I


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x3

    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 372
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx0:[I

    .line 373
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by0:[I

    .line 374
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->bx1:[I

    .line 375
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/JPXStream$JPXResLevel;->by1:[I

    .line 376
    return-void
.end method
