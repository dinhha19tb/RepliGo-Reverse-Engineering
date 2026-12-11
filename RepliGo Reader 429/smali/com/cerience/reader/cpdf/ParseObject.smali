.class public abstract Lcom/cerience/reader/cpdf/ParseObject;
.super Ljava/lang/Object;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/ParseObject$ParseArray;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseName;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseStream;,
        Lcom/cerience/reader/cpdf/ParseObject$ParseString;
    }
.end annotation


# instance fields
.field xpdfObj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/cerience/reader/cpdf/ParseObject;->xpdfObj:Ljava/lang/Object;

    .line 41
    return-void
.end method

.method public static createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;
    .locals 4
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 59
    instance-of v2, p0, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    .line 60
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;

    invoke-direct {v2, p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseBoolean;-><init>(Ljava/lang/Object;)V

    .line 83
    :goto_0
    return-object v2

    .line 61
    :cond_0
    instance-of v2, p0, Ljava/lang/Integer;

    if-nez v2, :cond_1

    instance-of v2, p0, Ljava/lang/Long;

    if-eqz v2, :cond_2

    .line 62
    :cond_1
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;

    invoke-direct {v2, p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    .line 63
    :cond_2
    instance-of v2, p0, Ljava/lang/Float;

    if-nez v2, :cond_3

    instance-of v2, p0, Ljava/lang/Double;

    if-eqz v2, :cond_4

    .line 64
    :cond_3
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;

    invoke-direct {v2, p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseFloat;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    .line 65
    :cond_4
    instance-of v2, p0, Ljava/lang/String;

    if-nez v2, :cond_5

    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v2, :cond_8

    .line 66
    :cond_5
    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v2, :cond_6

    move-object v2, p0

    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v1

    .line 67
    .local v1, "str":Ljava/lang/String;
    :goto_1
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_7

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2f

    if-ne v2, v3, :cond_7

    .line 68
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v2, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "str":Ljava/lang/String;
    :cond_6
    move-object v2, p0

    .line 66
    check-cast v2, Ljava/lang/String;

    move-object v1, v2

    goto :goto_1

    .line 70
    .restart local v1    # "str":Ljava/lang/String;
    :cond_7
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseString;

    invoke-direct {v2, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    .line 72
    .end local v1    # "str":Ljava/lang/String;
    :cond_8
    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v2, :cond_9

    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_a

    .line 73
    :cond_9
    invoke-static {p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v2

    goto :goto_0

    .line 74
    :cond_a
    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_d

    move-object v0, p0

    .line 75
    check-cast v0, Lcom/cerience/reader/pdf/PDFStream;

    .line 76
    .local v0, "s":Lcom/cerience/reader/pdf/PDFStream;
    instance-of v2, v0, Lcom/cerience/reader/pdf/FastFlateStream;

    if-eqz v2, :cond_c

    .line 77
    new-instance v0, Lcom/cerience/reader/pdf/WrapFastFlateStream;

    .end local v0    # "s":Lcom/cerience/reader/pdf/PDFStream;
    check-cast p0, Lcom/cerience/reader/pdf/FastFlateStream;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/WrapFastFlateStream;-><init>(Lcom/cerience/reader/pdf/FastFlateStream;)V

    .line 80
    .restart local v0    # "s":Lcom/cerience/reader/pdf/PDFStream;
    :cond_b
    :goto_2
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    invoke-direct {v2, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    .line 78
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_c
    instance-of v2, v0, Lcom/cerience/reader/pdf/DecryptStream;

    if-eqz v2, :cond_b

    .line 79
    new-instance v0, Lcom/cerience/reader/pdf/WrapDecryptStream;

    .end local v0    # "s":Lcom/cerience/reader/pdf/PDFStream;
    check-cast p0, Lcom/cerience/reader/pdf/DecryptStream;

    .end local p0    # "obj":Ljava/lang/Object;
    invoke-direct {v0, p0}, Lcom/cerience/reader/pdf/WrapDecryptStream;-><init>(Lcom/cerience/reader/pdf/DecryptStream;)V

    .restart local v0    # "s":Lcom/cerience/reader/pdf/PDFStream;
    goto :goto_2

    .line 81
    .end local v0    # "s":Lcom/cerience/reader/pdf/PDFStream;
    .restart local p0    # "obj":Ljava/lang/Object;
    :cond_d
    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v2, :cond_e

    .line 82
    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    invoke-direct {v2, p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 83
    :cond_e
    const/4 v2, 0x0

    goto/16 :goto_0
.end method


# virtual methods
.method getXpdfObj()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject;->xpdfObj:Ljava/lang/Object;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject;->xpdfObj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
