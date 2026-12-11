.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;
.super Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JBIG2PatternDict"
.end annotation


# instance fields
.field bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

.field size:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/JBIG2Stream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;II)V
    .locals 1
    .param p2, "segNumA"    # I
    .param p3, "sizeA"    # I

    .prologue
    .line 1176
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    .line 1177
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;I)V

    .line 1178
    iput p3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->size:I

    .line 1179
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->size:I

    new-array v0, v0, [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 1180
    return-void
.end method


# virtual methods
.method getBitmap(I)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 1
    .param p1, "idx"    # I

    .prologue
    .line 1195
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getSize()I
    .locals 1

    .prologue
    .line 1187
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->size:I

    return v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 1183
    const/4 v0, 0x2

    return v0
.end method

.method setBitmap(ILcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;)V
    .locals 1
    .param p1, "idx"    # I
    .param p2, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .prologue
    .line 1191
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2PatternDict;->bitmaps:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    aput-object p2, v0, p1

    .line 1192
    return-void
.end method
