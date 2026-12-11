.class Lcom/cerience/reader/pdf/GfxCMYK;
.super Ljava/lang/Object;
.source "GfxCMYK.java"


# instance fields
.field c:I

.field k:I

.field m:I

.field y:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0
    .param p1, "cA"    # I
    .param p2, "mA"    # I
    .param p3, "yA"    # I
    .param p4, "kA"    # I

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/cerience/reader/pdf/GfxCMYK;->c:I

    .line 23
    iput p2, p0, Lcom/cerience/reader/pdf/GfxCMYK;->m:I

    .line 24
    iput p3, p0, Lcom/cerience/reader/pdf/GfxCMYK;->y:I

    .line 25
    iput p4, p0, Lcom/cerience/reader/pdf/GfxCMYK;->k:I

    .line 26
    return-void
.end method
