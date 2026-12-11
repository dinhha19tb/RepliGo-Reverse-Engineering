.class Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
.super Ljava/lang/Object;
.source "GfxCIDFont.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/GfxCIDFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WidthExcep"
.end annotation


# instance fields
.field first:I

.field last:I

.field width:I


# direct methods
.method constructor <init>(III)V
    .locals 0
    .param p1, "firstA"    # I
    .param p2, "lastA"    # I
    .param p3, "widthA"    # I

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    .line 34
    iput p2, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->last:I

    .line 35
    iput p3, p0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->width:I

    .line 36
    return-void
.end method
