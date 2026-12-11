.class public Lcom/cerience/reader/render/XYPoint;
.super Ljava/lang/Object;
.source "XYPoint.java"


# instance fields
.field public x:I

.field public y:I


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
    .param p1, "xA"    # I
    .param p2, "yA"    # I

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 25
    iput p2, p0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 26
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/render/XYPoint;)V
    .locals 1
    .param p1, "pt"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iget v0, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    iput v0, p0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 30
    iget v0, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    iput v0, p0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 31
    return-void
.end method


# virtual methods
.method public equals(Lcom/cerience/reader/render/XYPoint;)Z
    .locals 3
    .param p1, "pt"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    const/4 v0, 0x0

    .line 34
    if-nez p1, :cond_1

    .line 36
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method
