.class Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;
.super Ljava/lang/Object;
.source "GfxCIDFont.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/GfxCIDFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CIDWidths"
.end annotation


# instance fields
.field defHeight:I

.field defVY:I

.field defWidth:I

.field exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

.field excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

.field nExceps:I

.field nExcepsV:I


# direct methods
.method constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defWidth:I

    .line 100
    const/16 v0, -0x3e8

    iput v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defHeight:I

    .line 101
    const/16 v0, 0x370

    iput v0, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->defVY:I

    .line 105
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->exceps:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    .line 106
    iput v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExceps:I

    .line 107
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->excepsV:[Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcepV;

    .line 108
    iput v1, p0, Lcom/cerience/reader/pdf/GfxCIDFont$CIDWidths;->nExcepsV:I

    .line 109
    return-void
.end method
