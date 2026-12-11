.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;
.super Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JBIG2SymbolDict"
.end annotation


# instance fields
.field bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

.field genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

.field size:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/JBIG2Stream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;II)V
    .locals 2
    .param p2, "segNumA"    # I
    .param p3, "sizeA"    # I

    .prologue
    const/4 v1, 0x0

    .line 1124
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    .line 1125
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;I)V

    .line 1126
    iput p3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->size:I

    .line 1127
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->size:I

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 1128
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1129
    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1130
    return-void
.end method


# virtual methods
.method getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 1
    .param p1, "idx"    # I

    .prologue
    .line 1145
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getGenericRegionStats()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;
    .locals 1

    .prologue
    .line 1157
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    return-object v0
.end method

.method getRefinementRegionStats()Lcom/cerience/reader/pdf/JArithmeticDecoderStats;
    .locals 1

    .prologue
    .line 1161
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    return-object v0
.end method

.method getSize()I
    .locals 1

    .prologue
    .line 1137
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->size:I

    return v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 1133
    const/4 v0, 0x1

    return v0
.end method

.method setBitmap(ILcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;)V
    .locals 1
    .param p1, "idx"    # I
    .param p2, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .prologue
    .line 1141
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    aput-object p2, v0, p1

    .line 1142
    return-void
.end method

.method setGenericRegionStats(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V
    .locals 0
    .param p1, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 1149
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->genericRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1150
    return-void
.end method

.method setRefinementRegionStats(Lcom/cerience/reader/pdf/JArithmeticDecoderStats;)V
    .locals 0
    .param p1, "stats"    # Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .prologue
    .line 1153
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2SymbolDict;->refinementRegionStats:Lcom/cerience/reader/pdf/JArithmeticDecoderStats;

    .line 1154
    return-void
.end method
