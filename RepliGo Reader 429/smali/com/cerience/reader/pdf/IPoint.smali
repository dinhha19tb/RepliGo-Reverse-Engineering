.class Lcom/cerience/reader/pdf/IPoint;
.super Ljava/lang/Object;
.source "IPoint.java"


# instance fields
.field x:I

.field y:I


# direct methods
.method constructor <init>(II)V
    .locals 0
    .param p1, "xA"    # I
    .param p2, "yA"    # I

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/cerience/reader/pdf/IPoint;->x:I

    .line 29
    iput p2, p0, Lcom/cerience/reader/pdf/IPoint;->y:I

    .line 30
    return-void
.end method
