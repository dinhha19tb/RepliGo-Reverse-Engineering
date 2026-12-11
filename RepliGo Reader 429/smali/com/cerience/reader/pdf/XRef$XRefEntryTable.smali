.class Lcom/cerience/reader/pdf/XRef$XRefEntryTable;
.super Ljava/lang/Object;
.source "XRef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/XRef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "XRefEntryTable"
.end annotation


# instance fields
.field public genArray:[S

.field public offsetArray:[I

.field public size:I

.field public typeArray:[B


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    .line 63
    return-void
.end method


# virtual methods
.method get(I)Lcom/cerience/reader/pdf/XRef$XRefEntry;
    .locals 2
    .param p1, "entryNum"    # I

    .prologue
    .line 88
    new-instance v0, Lcom/cerience/reader/pdf/XRef$XRefEntry;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/XRef$XRefEntry;-><init>()V

    .line 89
    .local v0, "entry":Lcom/cerience/reader/pdf/XRef$XRefEntry;
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    aget v1, v1, p1

    iput v1, v0, Lcom/cerience/reader/pdf/XRef$XRefEntry;->offset:I

    .line 90
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    aget-short v1, v1, p1

    iput-short v1, v0, Lcom/cerience/reader/pdf/XRef$XRefEntry;->gen:S

    .line 91
    iget-object v1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    aget-byte v1, v1, p1

    iput-byte v1, v0, Lcom/cerience/reader/pdf/XRef$XRefEntry;->type:B

    .line 92
    return-object v0
.end method

.method setSize(I)V
    .locals 6
    .param p1, "newSizeA"    # I

    .prologue
    const/4 v5, 0x0

    .line 67
    new-array v1, p1, [I

    .line 68
    .local v1, "newOffsetArray":[I
    new-array v0, p1, [S

    .line 69
    .local v0, "newGenArray":[S
    new-array v2, p1, [B

    .line 70
    .local v2, "newTypeArray":[B
    iget v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    if-lez v3, :cond_0

    .line 72
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    iget v4, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    invoke-static {v3, v5, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 73
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    iget v4, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    invoke-static {v3, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 74
    iget-object v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    iget v4, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 77
    :cond_0
    iget v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    const/4 v4, -0x1

    invoke-static {v1, v3, p1, v4}, Ljava/util/Arrays;->fill([IIII)V

    .line 78
    iget v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    invoke-static {v0, v3, p1, v5}, Ljava/util/Arrays;->fill([SIIS)V

    .line 79
    iget v3, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    invoke-static {v2, v3, p1, v5}, Ljava/util/Arrays;->fill([BIIB)V

    .line 81
    iput-object v1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->offsetArray:[I

    .line 82
    iput-object v0, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->genArray:[S

    .line 83
    iput-object v2, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->typeArray:[B

    .line 84
    iput p1, p0, Lcom/cerience/reader/pdf/XRef$XRefEntryTable;->size:I

    .line 85
    return-void
.end method
