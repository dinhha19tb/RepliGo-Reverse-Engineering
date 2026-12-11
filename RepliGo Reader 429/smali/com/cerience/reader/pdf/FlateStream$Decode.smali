.class Lcom/cerience/reader/pdf/FlateStream$Decode;
.super Ljava/lang/Object;
.source "FlateStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/FlateStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Decode"
.end annotation


# instance fields
.field bits:I

.field first:I


# direct methods
.method constructor <init>(II)V
    .locals 0
    .param p1, "bits"    # I
    .param p2, "first"    # I

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput p1, p0, Lcom/cerience/reader/pdf/FlateStream$Decode;->bits:I

    .line 72
    iput p2, p0, Lcom/cerience/reader/pdf/FlateStream$Decode;->first:I

    .line 73
    return-void
.end method
