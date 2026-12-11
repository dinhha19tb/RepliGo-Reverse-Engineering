.class Lcom/cerience/reader/cpdf/GraphicsCommand;
.super Ljava/lang/Object;
.source "GraphicsCommand.java"


# instance fields
.field private cmd:Ljava/lang/String;

.field private operands:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/GraphicsCommand;->operands:Ljava/util/Stack;

    .line 19
    return-void
.end method


# virtual methods
.method addOperand(Ljava/lang/Object;)V
    .locals 1
    .param p1, "operand"    # Ljava/lang/Object;

    .prologue
    .line 36
    iget-object v0, p0, Lcom/cerience/reader/cpdf/GraphicsCommand;->operands:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    return-void
.end method

.method getOperation()Ljava/lang/String;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lcom/cerience/reader/cpdf/GraphicsCommand;->cmd:Ljava/lang/String;

    return-object v0
.end method

.method getPrevOperand()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/cerience/reader/cpdf/GraphicsCommand;->operands:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 27
    const/4 v0, 0x0

    .line 28
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/GraphicsCommand;->operands:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method setOperation(Ljava/lang/String;)V
    .locals 0
    .param p1, "operation"    # Ljava/lang/String;

    .prologue
    .line 32
    iput-object p1, p0, Lcom/cerience/reader/cpdf/GraphicsCommand;->cmd:Ljava/lang/String;

    .line 33
    return-void
.end method
