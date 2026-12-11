.class public Lcom/cerience/reader/blocker/WordObj;
.super Ljava/lang/Object;
.source "WordObj.java"


# instance fields
.field public baseline:I

.field public firstChar:Lcom/cerience/reader/blocker/CharObj;

.field public fontSize:I

.field public lastChar:Lcom/cerience/reader/blocker/CharObj;

.field public nextWord:Lcom/cerience/reader/blocker/WordObj;

.field public prevWord:Lcom/cerience/reader/blocker/WordObj;

.field public xBegin:I

.field public xEnd:I

.field public yBegin:I

.field public yEnd:I


# direct methods
.method public constructor <init>(IIIIII)V
    .locals 1
    .param p1, "xBeginA"    # I
    .param p2, "yBeginA"    # I
    .param p3, "xEndA"    # I
    .param p4, "yEndA"    # I
    .param p5, "baselineA"    # I
    .param p6, "fontSizeA"    # I

    .prologue
    const/4 v0, 0x0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    .line 23
    iput-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->prevWord:Lcom/cerience/reader/blocker/WordObj;

    .line 24
    iput-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 25
    iput-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 28
    iput p1, p0, Lcom/cerience/reader/blocker/WordObj;->xBegin:I

    .line 29
    iput p2, p0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    .line 30
    iput p3, p0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    .line 31
    iput p4, p0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    .line 32
    iput p5, p0, Lcom/cerience/reader/blocker/WordObj;->baseline:I

    .line 33
    iput p6, p0, Lcom/cerience/reader/blocker/WordObj;->fontSize:I

    .line 34
    return-void
.end method


# virtual methods
.method public AddChar(Lcom/cerience/reader/blocker/CharObj;)V
    .locals 2
    .param p1, "charObj"    # Lcom/cerience/reader/blocker/CharObj;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    if-nez v0, :cond_1

    .line 38
    iput-object p1, p0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 39
    iput-object p1, p0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 51
    :cond_0
    :goto_0
    return-void

    .line 42
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iput-object p1, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 43
    iget-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iput-object v0, p1, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    .line 44
    iput-object p1, p0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    .line 45
    iget v0, p1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    iget v1, p0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    if-ge v0, v1, :cond_2

    .line 46
    iget v0, p1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    iput v0, p0, Lcom/cerience/reader/blocker/WordObj;->yBegin:I

    .line 47
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/blocker/WordObj;->lastChar:Lcom/cerience/reader/blocker/CharObj;

    iget v0, v0, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/WordObj;->xEnd:I

    .line 48
    iget v0, p1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    iget v1, p0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    if-le v0, v1, :cond_0

    .line 49
    iget v0, p1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    iput v0, p0, Lcom/cerience/reader/blocker/WordObj;->yEnd:I

    goto :goto_0
.end method
