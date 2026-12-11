.class Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;
.super Ljava/lang/Object;
.source "FlateStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/FlateStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HuffmanTab"
.end annotation


# instance fields
.field len:[I

.field maxLen:I

.field maxLenMask:I

.field val:[I


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    .line 44
    iput-object v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    .line 45
    iput v0, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    .line 46
    iput v0, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    .line 47
    return-void
.end method

.method constructor <init>([[II)V
    .locals 5
    .param p1, "tab"    # [[I
    .param p2, "maxLenA"    # I

    .prologue
    const/4 v4, 0x1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    array-length v1, p1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    .line 53
    array-length v1, p1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    .line 54
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p1

    if-lt v0, v1, :cond_0

    .line 58
    iput p2, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    .line 59
    iget v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLen:I

    shl-int v1, v4, v1

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->maxLenMask:I

    .line 60
    return-void

    .line 55
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->len:[I

    aget-object v2, p1, v0

    const/4 v3, 0x0

    aget v2, v2, v3

    aput v2, v1, v0

    .line 56
    iget-object v1, p0, Lcom/cerience/reader/pdf/FlateStream$HuffmanTab;->val:[I

    aget-object v2, p1, v0

    aget v2, v2, v4

    aput v2, v1, v0

    .line 54
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
