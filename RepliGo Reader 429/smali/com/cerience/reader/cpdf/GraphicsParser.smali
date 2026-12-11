.class Lcom/cerience/reader/cpdf/GraphicsParser;
.super Ljava/lang/Object;
.source "GraphicsParser.java"


# instance fields
.field private data:[B

.field private index:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "string"    # Ljava/lang/String;

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    .line 25
    return-void
.end method


# virtual methods
.method getNextCommand()Lcom/cerience/reader/cpdf/GraphicsCommand;
    .locals 4

    .prologue
    .line 28
    new-instance v1, Lcom/cerience/reader/cpdf/GraphicsCommand;

    invoke-direct {v1}, Lcom/cerience/reader/cpdf/GraphicsCommand;-><init>()V

    .line 29
    .local v1, "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    :goto_0
    iget v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    array-length v3, v3

    if-lt v2, v3, :cond_1

    .line 43
    :goto_1
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/GraphicsCommand;->getOperation()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v1, 0x0

    .end local v1    # "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    :cond_0
    return-object v1

    .line 30
    .restart local v1    # "cmd":Lcom/cerience/reader/cpdf/GraphicsCommand;
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    aget-byte v0, v2, v3

    .line 31
    .local v0, "c":I
    invoke-static {v0}, Ljava/lang/Character;->isDigit(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 32
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/GraphicsParser;->parseDigits()Ljava/lang/Number;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/GraphicsCommand;->addOperand(Ljava/lang/Object;)V

    goto :goto_0

    .line 33
    :cond_2
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 34
    iget v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    goto :goto_0

    .line 35
    :cond_3
    const/16 v2, 0x2f

    if-ne v0, v2, :cond_4

    .line 36
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/GraphicsParser;->parseChars()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/GraphicsCommand;->addOperand(Ljava/lang/Object;)V

    goto :goto_0

    .line 39
    :cond_4
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/GraphicsParser;->parseChars()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/GraphicsCommand;->setOperation(Ljava/lang/String;)V

    goto :goto_1
.end method

.method parseChars()Ljava/lang/String;
    .locals 5

    .prologue
    .line 69
    iget v1, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    .line 70
    .local v1, "startIndex":I
    iget-object v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    .line 71
    .local v0, "c":I
    :goto_0
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 77
    :cond_0
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    sub-int/2addr v4, v1

    invoke-direct {v2, v3, v1, v4}, Ljava/lang/String;-><init>([BII)V

    return-object v2

    .line 72
    :cond_1
    iget v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    .line 73
    iget v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    array-length v3, v3

    if-eq v2, v3, :cond_0

    .line 75
    iget-object v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    aget-byte v2, v2, v3

    and-int/lit16 v0, v2, 0xff

    goto :goto_0
.end method

.method parseDigits()Ljava/lang/Number;
    .locals 6

    .prologue
    .line 47
    iget v2, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    .line 48
    .local v2, "startIndex":I
    const/4 v1, 0x0

    .line 49
    .local v1, "isFloat":Z
    iget-object v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    aget-byte v3, v3, v4

    and-int/lit16 v0, v3, 0xff

    .line 50
    .local v0, "c":I
    :cond_0
    :goto_0
    invoke-static {v0}, Ljava/lang/Character;->isDigit(I)Z

    move-result v3

    if-nez v3, :cond_2

    .line 63
    :cond_1
    if-eqz v1, :cond_3

    .line 64
    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v5, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    sub-int/2addr v5, v2

    invoke-direct {v3, v4, v2, v5}, Ljava/lang/String;-><init>([BII)V

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    .line 65
    :goto_1
    return-object v3

    .line 51
    :cond_2
    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    .line 52
    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    array-length v4, v4

    if-eq v3, v4, :cond_1

    .line 54
    iget-object v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    aget-byte v3, v3, v4

    and-int/lit16 v0, v3, 0xff

    .line 55
    const/16 v3, 0x2e

    if-ne v0, v3, :cond_0

    .line 56
    const/4 v1, 0x1

    .line 57
    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    .line 58
    iget v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    array-length v4, v4

    if-eq v3, v4, :cond_1

    .line 60
    iget-object v3, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    aget-byte v3, v3, v4

    and-int/lit16 v0, v3, 0xff

    goto :goto_0

    .line 65
    :cond_3
    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->data:[B

    iget v5, p0, Lcom/cerience/reader/cpdf/GraphicsParser;->index:I

    sub-int/2addr v5, v2

    invoke-direct {v3, v4, v2, v5}, Ljava/lang/String;-><init>([BII)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_1
.end method
