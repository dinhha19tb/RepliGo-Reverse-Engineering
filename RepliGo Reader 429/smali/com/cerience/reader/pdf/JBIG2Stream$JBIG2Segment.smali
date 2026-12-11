.class abstract Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
.super Ljava/lang/Object;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "JBIG2Segment"
.end annotation


# instance fields
.field private segNum:I

.field final synthetic this$0:Lcom/cerience/reader/pdf/JBIG2Stream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;I)V
    .locals 0
    .param p2, "segNumA"    # I

    .prologue
    .line 618
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 619
    iput p2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->segNum:I

    .line 620
    return-void
.end method


# virtual methods
.method getSegNum()I
    .locals 1

    .prologue
    .line 627
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->segNum:I

    return v0
.end method

.method abstract getType()I
.end method

.method setSegNum(I)V
    .locals 0
    .param p1, "segNumA"    # I

    .prologue
    .line 623
    iput p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;->segNum:I

    .line 624
    return-void
.end method
