.class Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;
.super Ljava/lang/Object;
.source "FoFiType1C.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/fofi/FoFiType1C;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Type1CTopDict"
.end annotation


# instance fields
.field charStringsOffset:I

.field charsetOffset:I

.field encodingOffset:I

.field fdArrayOffset:I

.field fdSelectOffset:I

.field firstOp:I

.field fontBBox:[D

.field fontMatrix:[D

.field privateOffset:I

.field privateSize:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const/4 v0, 0x6

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontMatrix:[D

    .line 59
    const/4 v0, 0x4

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;->fontBBox:[D

    .line 55
    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0}, Lcom/cerience/reader/fofi/FoFiType1C$Type1CTopDict;-><init>()V

    return-void
.end method
