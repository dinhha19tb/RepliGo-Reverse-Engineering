.class Lcom/cerience/reader/pdf/FPoint;
.super Ljava/lang/Object;
.source "FPoint.java"


# instance fields
.field x:F

.field y:F


# direct methods
.method constructor <init>(FF)V
    .locals 0
    .param p1, "xA"    # F
    .param p2, "yA"    # F

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/cerience/reader/pdf/FPoint;->x:F

    .line 29
    iput p2, p0, Lcom/cerience/reader/pdf/FPoint;->y:F

    .line 30
    return-void
.end method
