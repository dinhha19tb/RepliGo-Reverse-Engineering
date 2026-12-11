.class Lcom/cerience/reader/pdf/GfxFontChar;
.super Ljava/lang/Object;
.source "GfxFontChar.java"


# instance fields
.field code:I

.field dx:I

.field dy:I

.field n:I

.field originX:I

.field originY:I

.field u:[I

.field uLen:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    .line 38
    return-void
.end method
