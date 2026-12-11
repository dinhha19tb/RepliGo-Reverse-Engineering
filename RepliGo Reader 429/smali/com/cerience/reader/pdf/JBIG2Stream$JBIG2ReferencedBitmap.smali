.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
.super Ljava/lang/Object;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JBIG2ReferencedBitmap"
.end annotation


# instance fields
.field bitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

.field combOp:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

.field x:I

.field y:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V
    .locals 0
    .param p2, "bitmapA"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p3, "xA"    # I
    .param p4, "yA"    # I
    .param p5, "combOpA"    # I

    .prologue
    .line 1231
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1232
    iput-object p2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->bitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .line 1233
    iput p3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->x:I

    .line 1234
    iput p4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->y:I

    .line 1235
    iput p5, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->combOp:I

    .line 1236
    return-void
.end method
