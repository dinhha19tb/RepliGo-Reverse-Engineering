.class public Lcom/cerience/reader/render/XYDimension;
.super Ljava/lang/Object;
.source "XYDimension.java"


# instance fields
.field public height:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0
    .param p1, "widthA"    # I
    .param p2, "heightA"    # I

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/cerience/reader/render/XYDimension;->width:I

    .line 25
    iput p2, p0, Lcom/cerience/reader/render/XYDimension;->height:I

    .line 26
    return-void
.end method


# virtual methods
.method public equals(II)Z
    .locals 1
    .param p1, "widthA"    # I
    .param p2, "heightA"    # I

    .prologue
    .line 29
    iget v0, p0, Lcom/cerience/reader/render/XYDimension;->width:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/XYDimension;->height:I

    if-ne v0, p2, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
