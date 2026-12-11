.class Lcom/cerience/reader/pdf/GfxColor;
.super Ljava/lang/Object;
.source "GfxColor.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field static final comp1:I = 0x10000

.field static final maxComps:I = 0x20


# instance fields
.field c:[I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    .line 51
    return-void
.end method

.method static byteToCol(B)I
    .locals 2
    .param p0, "x"    # B

    .prologue
    .line 38
    shl-int/lit8 v0, p0, 0x8

    add-int/2addr v0, p0

    shr-int/lit8 v1, p0, 0x7

    add-int/2addr v0, v1

    return v0
.end method

.method static colToByte(I)I
    .locals 2
    .param p0, "x"    # I

    .prologue
    .line 43
    shl-int/lit8 v0, p0, 0x8

    sub-int/2addr v0, p0

    const v1, 0x8000

    add-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x10

    int-to-byte v0, v0

    return v0
.end method

.method static colToDbl(I)D
    .locals 4
    .param p0, "x"    # I

    .prologue
    .line 30
    int-to-double v0, p0

    const-wide/high16 v2, 0x40f0000000000000L    # 65536.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method static dblToCol(D)I
    .locals 2
    .param p0, "x"    # D

    .prologue
    .line 26
    const-wide/high16 v0, 0x40f0000000000000L    # 65536.0

    mul-double/2addr v0, p0

    double-to-int v0, v0

    return v0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 61
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 62
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    .line 63
    return-object v0
.end method

.method set(Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 4
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v3, 0x0

    .line 55
    iget-object v0, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/16 v2, 0x20

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 56
    return-void
.end method
