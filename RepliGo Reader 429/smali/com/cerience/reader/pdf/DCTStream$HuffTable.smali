.class Lcom/cerience/reader/pdf/DCTStream$HuffTable;
.super Ljava/lang/Object;
.source "DCTStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/DCTStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HuffTable"
.end annotation


# instance fields
.field diffCode:[S

.field firstCode:[S

.field firstSym:[B

.field lengthLookup:[I

.field numCodes:[S

.field sym:[B

.field valueLookup:[I


# direct methods
.method private constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/16 v1, 0x11

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstSym:[B

    .line 55
    new-array v0, v1, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->firstCode:[S

    .line 57
    new-array v0, v1, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->numCodes:[S

    .line 60
    new-array v0, v1, [S

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->diffCode:[S

    .line 62
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->sym:[B

    .line 63
    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->lengthLookup:[I

    .line 64
    iput-object v2, p0, Lcom/cerience/reader/pdf/DCTStream$HuffTable;->valueLookup:[I

    .line 51
    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/DCTStream$HuffTable;)V
    .locals 0

    .prologue
    .line 51
    invoke-direct {p0}, Lcom/cerience/reader/pdf/DCTStream$HuffTable;-><init>()V

    return-void
.end method
