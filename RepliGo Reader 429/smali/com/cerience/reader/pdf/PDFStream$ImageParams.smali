.class Lcom/cerience/reader/pdf/PDFStream$ImageParams;
.super Ljava/lang/Object;
.source "PDFStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/PDFStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ImageParams"
.end annotation


# static fields
.field static final csDeviceCMYK:I = 0x3

.field static final csDeviceGray:I = 0x1

.field static final csDeviceRGB:I = 0x2

.field static final csNone:I


# instance fields
.field bits:I

.field csMode:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput v0, p0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->bits:I

    .line 37
    iput v0, p0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    .line 38
    return-void
.end method
