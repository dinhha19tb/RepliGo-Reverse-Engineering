.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
.super Ljava/lang/Object;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JBIG2HuffmanTable"
.end annotation


# instance fields
.field prefix:I

.field prefixLen:I

.field rangeLen:I

.field val:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0
    .param p1, "valA"    # I
    .param p2, "prefixLenA"    # I
    .param p3, "rangeLenA"    # I
    .param p4, "prefixA"    # I

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .line 52
    iput p2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    .line 53
    iput p3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    .line 54
    iput p4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefix:I

    .line 55
    return-void
.end method
