.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;
.super Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JBIG2CodeTable"
.end annotation


# instance fields
.field table:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

.field final synthetic this$0:Lcom/cerience/reader/pdf/JBIG2Stream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;I[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)V
    .locals 0
    .param p2, "segNumA"    # I
    .param p3, "tableA"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .prologue
    .line 1208
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    .line 1209
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;I)V

    .line 1210
    iput-object p3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->table:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .line 1211
    return-void
.end method


# virtual methods
.method getHuffTable()[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .locals 1

    .prologue
    .line 1218
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2CodeTable;->table:[Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    return-object v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 1214
    const/4 v0, 0x3

    return v0
.end method
