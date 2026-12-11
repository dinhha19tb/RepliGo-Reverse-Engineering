.class public Lcom/cerience/reader/render/ColorMode;
.super Ljava/lang/Object;
.source "ColorMode.java"


# static fields
.field public static final NIGHT_BACK_COLOR:I = -0x1000000

.field public static final NIGHT_FORE_COLOR:I = -0x333334

.field public static final NORMAL_BACK_COLOR:I = -0x1

.field public static final NORMAL_FORE_COLOR:I = -0x1000000

.field public static final SEPIA_BACK_COLOR:I = -0x162746

.field public static final SEPIA_FORE_COLOR:I = -0xa5bed7


# instance fields
.field public backColor:I

.field public foreColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/render/ColorMode;->backColor:I

    .line 25
    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/cerience/reader/render/ColorMode;->foreColor:I

    .line 26
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .param p1, "backColorA"    # I
    .param p2, "foreColorA"    # I

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/cerience/reader/render/ColorMode;->backColor:I

    .line 30
    iput p2, p0, Lcom/cerience/reader/render/ColorMode;->foreColor:I

    .line 31
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 34
    move-object v0, p1

    check-cast v0, Lcom/cerience/reader/render/ColorMode;

    iget v0, v0, Lcom/cerience/reader/render/ColorMode;->backColor:I

    iget v1, p0, Lcom/cerience/reader/render/ColorMode;->backColor:I

    if-ne v0, v1, :cond_0

    check-cast p1, Lcom/cerience/reader/render/ColorMode;

    .end local p1    # "o":Ljava/lang/Object;
    iget v0, p1, Lcom/cerience/reader/render/ColorMode;->foreColor:I

    iget v1, p0, Lcom/cerience/reader/render/ColorMode;->foreColor:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
