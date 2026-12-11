.class Lcom/cerience/reader/pdf/AnnotBorderStyle;
.super Ljava/lang/Object;
.source "AnnotBorderStyle.java"


# static fields
.field static final borderBeveled:I = 0x3

.field static final borderDashed:I = 0x2

.field static final borderInset:I = 0x4

.field static final borderSolid:I = 0x1

.field static final borderUnderlined:I = 0x5


# instance fields
.field private b:D

.field private dash:[D

.field private g:D

.field private r:D

.field private type:I

.field private width:D


# direct methods
.method constructor <init>(ID[DDDD)V
    .locals 4
    .param p1, "typeA"    # I
    .param p2, "widthA"    # D
    .param p4, "dashA"    # [D
    .param p5, "rA"    # D
    .param p7, "gA"    # D
    .param p9, "bA"    # D

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->type:I

    .line 34
    iput-wide p2, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->width:D

    .line 35
    iput-object p4, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->dash:[D

    .line 36
    iput-wide p5, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->r:D

    .line 37
    iput-wide p7, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->g:D

    .line 38
    iput-wide p9, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->b:D

    .line 39
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->dash:[D

    if-nez v0, :cond_0

    .line 41
    const/4 v0, 0x1

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->dash:[D

    .line 42
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->dash:[D

    const/4 v1, 0x0

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    aput-wide v2, v0, v1

    .line 44
    :cond_0
    return-void
.end method


# virtual methods
.method getColorB()D
    .locals 2

    .prologue
    .line 67
    iget-wide v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->b:D

    return-wide v0
.end method

.method getColorG()D
    .locals 2

    .prologue
    .line 63
    iget-wide v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->g:D

    return-wide v0
.end method

.method getColorR()D
    .locals 2

    .prologue
    .line 59
    iget-wide v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->r:D

    return-wide v0
.end method

.method getDash()[D
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->dash:[D

    return-object v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 47
    iget v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->type:I

    return v0
.end method

.method getWidth()D
    .locals 2

    .prologue
    .line 51
    iget-wide v0, p0, Lcom/cerience/reader/pdf/AnnotBorderStyle;->width:D

    return-wide v0
.end method
