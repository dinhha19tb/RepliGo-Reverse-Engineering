.class Lcom/cerience/reader/pdf/JPXStream$JPXImage;
.super Ljava/lang/Object;
.source "JPXStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JPXStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JPXImage"
.end annotation


# instance fields
.field nComps:I

.field nXTiles:I

.field nYTiles:I

.field tiles:[Lcom/cerience/reader/pdf/JPXStream$JPXTile;

.field xOffset:I

.field xSize:I

.field xTileOffset:I

.field xTileSize:I

.field yOffset:I

.field ySize:I

.field yTileOffset:I

.field yTileSize:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/JPXStream$JPXImage;)V
    .locals 0

    .prologue
    .line 445
    invoke-direct {p0}, Lcom/cerience/reader/pdf/JPXStream$JPXImage;-><init>()V

    return-void
.end method
