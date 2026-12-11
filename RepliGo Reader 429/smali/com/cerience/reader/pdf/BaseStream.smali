.class abstract Lcom/cerience/reader/pdf/BaseStream;
.super Lcom/cerience/reader/pdf/PDFStream;
.source "BaseStream.java"


# instance fields
.field private dict:Lcom/cerience/reader/pdf/PDFDict;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 0
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PDFStream;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/cerience/reader/pdf/BaseStream;->dict:Lcom/cerience/reader/pdf/PDFDict;

    .line 29
    return-void
.end method


# virtual methods
.method getBaseStream()Lcom/cerience/reader/pdf/BaseStream;
    .locals 0

    .prologue
    .line 49
    return-object p0
.end method

.method public getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/cerience/reader/pdf/BaseStream;->dict:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getFileName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 68
    const/4 v0, 0x0

    return-object v0
.end method

.method abstract getStart()I
.end method

.method getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 0

    .prologue
    .line 57
    return-object p0
.end method

.method isBinary(Z)Z
    .locals 0
    .param p1, "last"    # Z

    .prologue
    .line 42
    return p1
.end method

.method abstract makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;
.end method

.method abstract moveStart(I)V
.end method
