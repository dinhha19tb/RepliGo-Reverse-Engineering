.class Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;
.super Ljava/lang/Object;
.source "TableUnicodeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/TableUnicodeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "UnicodeMapRange"
.end annotation


# instance fields
.field code:I

.field end:I

.field nBytes:I

.field start:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0
    .param p1, "startA"    # I
    .param p2, "endA"    # I
    .param p3, "codeA"    # I
    .param p4, "nBytesA"    # I

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput p1, p0, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->start:I

    .line 33
    iput p2, p0, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->end:I

    .line 34
    iput p3, p0, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->code:I

    .line 35
    iput p4, p0, Lcom/cerience/reader/pdf/TableUnicodeMap$UnicodeMapRange;->nBytes:I

    .line 36
    return-void
.end method
