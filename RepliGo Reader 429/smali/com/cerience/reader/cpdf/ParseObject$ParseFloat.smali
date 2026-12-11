.class public Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseFloat"
.end annotation


# instance fields
.field value:D


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 148
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 149
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_1

    .line 150
    check-cast p1, Ljava/lang/Float;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    iput-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;->value:D

    .line 153
    :cond_0
    :goto_0
    return-void

    .line 151
    .restart local p1    # "obj":Ljava/lang/Object;
    :cond_1
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_0

    .line 152
    check-cast p1, Ljava/lang/Double;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;->value:D

    goto :goto_0
.end method


# virtual methods
.method getFloat()D
    .locals 2

    .prologue
    .line 156
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;->value:D

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 160
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;->value:D

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 2
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 164
    iget-wide v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;->value:D

    double-to-float v0, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToFloatStr(FI)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 165
    return-void
.end method
