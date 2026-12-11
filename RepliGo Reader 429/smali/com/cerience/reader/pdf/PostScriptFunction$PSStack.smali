.class Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;
.super Ljava/lang/Object;
.source "PostScriptFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/PostScriptFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PSStack"
.end annotation


# instance fields
.field private stack:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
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
    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    .line 79
    return-void
.end method

.method private checkUnderflow()Z
    .locals 2

    .prologue
    .line 205
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 206
    const/4 v0, -0x1

    const-string v1, "Stack underflow in PostScript function"

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 207
    const/4 v0, 0x0

    .line 209
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method copy(I)V
    .locals 4
    .param p1, "n"    # I

    .prologue
    .line 155
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v1, p1, :cond_1

    .line 156
    const/4 v1, -0x1

    const-string v2, "Stack underflow in PostScript function"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 162
    :cond_0
    return-void

    .line 159
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 160
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    sub-int/2addr v3, p1

    invoke-virtual {v2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 159
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method index(I)V
    .locals 3
    .param p1, "i"    # I

    .prologue
    .line 189
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt p1, v1, :cond_0

    .line 190
    const/4 v1, -0x1

    const-string v2, "Stack underflow in PostScript function"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 195
    :goto_0
    return-void

    .line 193
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, p1

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    .line 194
    .local v0, "obj":Ljava/lang/Object;
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method pop()V
    .locals 2

    .prologue
    .line 198
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->checkUnderflow()Z

    move-result v0

    if-nez v0, :cond_0

    .line 202
    :goto_0
    return-void

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    goto :goto_0
.end method

.method popBool()Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 96
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->checkUnderflow()Z

    move-result v2

    if-nez v2, :cond_0

    .line 103
    :goto_0
    return v1

    .line 99
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/Boolean;

    if-nez v2, :cond_1

    .line 100
    const/4 v2, -0x1

    const-string v3, "Type mismatch in PostScript function"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 103
    :cond_1
    check-cast v0, Ljava/lang/Boolean;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_0
.end method

.method popInt()I
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 109
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->checkUnderflow()Z

    move-result v2

    if-nez v2, :cond_0

    .line 116
    :goto_0
    return v1

    .line 112
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj":Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/Integer;

    if-nez v2, :cond_1

    .line 113
    const/4 v2, -0x1

    const-string v3, "Type mismatch in PostScript function"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 116
    :cond_1
    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0
.end method

.method popNum()D
    .locals 5

    .prologue
    const-wide/16 v1, 0x0

    .line 122
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->checkUnderflow()Z

    move-result v3

    if-nez v3, :cond_0

    .line 129
    :goto_0
    return-wide v1

    .line 125
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v4, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj":Ljava/lang/Object;
    instance-of v3, v0, Ljava/lang/Number;

    if-nez v3, :cond_1

    .line 126
    const/4 v3, -0x1

    const-string v4, "Type mismatch in PostScript function"

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 129
    :cond_1
    check-cast v0, Ljava/lang/Number;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    goto :goto_0
.end method

.method pushBool(Z)V
    .locals 2
    .param p1, "booln"    # Z

    .prologue
    .line 82
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, p1}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 83
    return-void
.end method

.method pushInt(I)V
    .locals 2
    .param p1, "intg"    # I

    .prologue
    .line 86
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 87
    return-void
.end method

.method pushReal(D)V
    .locals 2
    .param p1, "real"    # D

    .prologue
    .line 90
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    new-instance v1, Ljava/lang/Double;

    invoke-direct {v1, p1, p2}, Ljava/lang/Double;-><init>(D)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 91
    return-void
.end method

.method roll(II)V
    .locals 5
    .param p1, "n"    # I
    .param p2, "j"    # I

    .prologue
    .line 168
    if-ltz p2, :cond_2

    .line 169
    rem-int/2addr p2, p1

    .line 176
    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v2

    .line 177
    .local v2, "sz":I
    if-lez p1, :cond_1

    if-gt p1, v2, :cond_1

    if-nez p2, :cond_3

    .line 184
    :cond_1
    return-void

    .line 171
    .end local v2    # "sz":I
    :cond_2
    neg-int v3, p2

    rem-int p2, v3, p1

    .line 172
    if-eqz p2, :cond_0

    .line 173
    sub-int p2, p1, p2

    goto :goto_0

    .line 180
    .restart local v2    # "sz":I
    :cond_3
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, p2, :cond_1

    .line 181
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {v3, v4}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v1

    .line 182
    .local v1, "obj":Ljava/lang/Object;
    iget-object v3, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    sub-int v4, v2, p1

    invoke-virtual {v3, v4, v1}, Ljava/util/Vector;->add(ILjava/lang/Object;)V

    .line 180
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method topIsInt()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 133
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v1, v0, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method topIsReal()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 143
    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v1, v0, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Double;

    if-eqz v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method topTwoAreInts()Z
    .locals 2

    .prologue
    .line 137
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 138
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 137
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method topTwoAreNums()Z
    .locals 2

    .prologue
    .line 147
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 148
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    iget-object v1, p0, Lcom/cerience/reader/pdf/PostScriptFunction$PSStack;->stack:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    .line 147
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
