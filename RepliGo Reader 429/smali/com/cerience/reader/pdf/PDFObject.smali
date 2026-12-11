.class public Lcom/cerience/reader/pdf/PDFObject;
.super Ljava/lang/Object;
.source "PDFObject.java"


# static fields
.field public static final PDFOBJ_ARRAY:I = 0x7

.field public static final PDFOBJ_BOOLEAN:I = 0xb

.field public static final PDFOBJ_COMMAND:I = 0x3

.field public static final PDFOBJ_DICT:I = 0x8

.field public static final PDFOBJ_EOF:I = 0xc

.field public static final PDFOBJ_ERROR:I = 0xd

.field public static final PDFOBJ_FLOAT:I = 0x2

.field public static final PDFOBJ_INTEGER:I = 0x1

.field public static final PDFOBJ_NAME:I = 0x4

.field public static final PDFOBJ_NULL:I = 0xe

.field public static final PDFOBJ_PDFSTRING:I = 0x6

.field public static final PDFOBJ_REFERENCE:I = 0xa

.field public static final PDFOBJ_STREAM:I = 0x9

.field public static final PDFOBJ_STRING:I = 0x5


# instance fields
.field public floatNum:F

.field public intNum:I

.field public obj:Ljava/lang/Object;

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 45
    return-void
.end method


# virtual methods
.method doubleValue()D
    .locals 2

    .prologue
    .line 72
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 73
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    int-to-double v0, v0

    .line 75
    :goto_0
    return-wide v0

    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    float-to-double v0, v0

    goto :goto_0
.end method

.method floatValue()F
    .locals 2

    .prologue
    .line 64
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 65
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    int-to-float v0, v0

    .line 67
    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    goto :goto_0
.end method

.method intValue()I
    .locals 2

    .prologue
    .line 56
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 57
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 59
    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    float-to-int v0, v0

    goto :goto_0
.end method

.method isNumber()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 48
    iget v1, p0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v1, v0, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 51
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
