.class Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;
.super Ljava/lang/Object;
.source "GfxCIDFont.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/GfxCIDFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WidthExcepV"
.end annotation


# instance fields
.field first:I

.field height:I

.field last:I

.field vx:I

.field vy:I


# direct methods
.method constructor <init>(IIIII)V
    .locals 0
    .param p1, "firstA"    # I
    .param p2, "lastA"    # I
    .param p3, "heightA"    # I
    .param p4, "vxA"    # I
    .param p5, "vyA"    # I

    .prologue
    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput p1, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->first:I

    .line 66
    iput p2, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->last:I

    .line 67
    iput p3, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->height:I

    .line 68
    iput p4, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->vx:I

    .line 69
    iput p5, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;->vy:I

    .line 70
    return-void
.end method
