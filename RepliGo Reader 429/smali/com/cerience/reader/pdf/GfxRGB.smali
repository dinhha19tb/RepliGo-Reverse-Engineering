.class Lcom/cerience/reader/pdf/GfxRGB;
.super Ljava/lang/Object;
.source "GfxRGB.java"


# instance fields
.field b:I

.field g:I

.field r:I


# direct methods
.method constructor <init>(III)V
    .locals 0
    .param p1, "rA"    # I
    .param p2, "gA"    # I
    .param p3, "bA"    # I

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    .line 23
    iput p2, p0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    .line 24
    iput p3, p0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    .line 25
    return-void
.end method
