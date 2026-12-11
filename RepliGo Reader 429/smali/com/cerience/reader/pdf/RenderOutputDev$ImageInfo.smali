.class Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;
.super Ljava/lang/Object;
.source "RenderOutputDev.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/RenderOutputDev;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ImageInfo"
.end annotation


# instance fields
.field public bbox:Lcom/cerience/reader/render/XYRect;

.field public rotationMirror:I

.field public ulx:F

.field public uly:F


# direct methods
.method constructor <init>(IIIIFFI)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "ulxA"    # F
    .param p6, "ulyA"    # F
    .param p7, "rotationMirrorA"    # I

    .prologue
    .line 1518
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1519
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    .line 1520
    iput p5, p0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    .line 1521
    iput p6, p0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    .line 1522
    iput p7, p0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    .line 1523
    return-void
.end method
