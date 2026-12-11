.class Lcom/cerience/reader/pdf/GfxBBox;
.super Ljava/lang/Object;
.source "GfxBBox.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field xMax:F

.field xMin:F

.field yMax:F

.field yMin:F


# direct methods
.method constructor <init>(FFFF)V
    .locals 0
    .param p1, "xMinA"    # F
    .param p2, "yMinA"    # F
    .param p3, "xMaxA"    # F
    .param p4, "yMaxA"    # F

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    .line 27
    iput p2, p0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    .line 28
    iput p3, p0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    .line 29
    iput p4, p0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    .line 30
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 5

    .prologue
    .line 33
    new-instance v0, Lcom/cerience/reader/pdf/GfxBBox;

    iget v1, p0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    iget v2, p0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    iget v3, p0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    iget v4, p0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/GfxBBox;-><init>(FFFF)V

    return-object v0
.end method
