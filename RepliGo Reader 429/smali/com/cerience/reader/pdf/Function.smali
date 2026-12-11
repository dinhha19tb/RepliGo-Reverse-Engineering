.class abstract Lcom/cerience/reader/pdf/Function;
.super Ljava/lang/Object;
.source "Function.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field static final maxInputs:I = 0x20

.field static final maxOutputs:I = 0x20


# instance fields
.field protected domain:[[D

.field protected hasRange:Z

.field protected m:I

.field protected n:I

.field protected range:[[D


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method protected static parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;
    .locals 7
    .param p0, "funcObj"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x0

    const/4 v6, -0x1

    .line 55
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_0

    move-object v4, p0

    .line 56
    check-cast v4, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 66
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_0
    const-string v4, "/FunctionType"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Integer;

    if-nez v4, :cond_3

    .line 67
    const-string v4, "Function type is missing or wrong type"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 85
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v3    # "obj1":Ljava/lang/Object;
    :goto_1
    return-object v1

    .line 57
    :cond_0
    instance-of v4, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_1

    move-object v0, p0

    .line 58
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 59
    .restart local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    goto :goto_0

    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1
    const-string v4, "/Identity"

    if-ne p0, v4, :cond_2

    .line 60
    new-instance v1, Lcom/cerience/reader/pdf/IdentityFunction;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/IdentityFunction;-><init>()V

    goto :goto_1

    .line 62
    :cond_2
    const-string v4, "Expected function dictionary or stream"

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 70
    .restart local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v3    # "obj1":Ljava/lang/Object;
    :cond_3
    check-cast v3, Ljava/lang/Integer;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 72
    .local v2, "funcType":I
    if-nez v2, :cond_4

    .line 73
    invoke-static {p0, v0}, Lcom/cerience/reader/pdf/SampledFunction;->parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/SampledFunction;

    move-result-object v1

    .line 74
    .local v1, "func":Lcom/cerience/reader/pdf/Function;
    goto :goto_1

    .end local v1    # "func":Lcom/cerience/reader/pdf/Function;
    :cond_4
    const/4 v4, 0x2

    if-ne v2, v4, :cond_5

    .line 75
    invoke-static {p0, v0}, Lcom/cerience/reader/pdf/ExponentialFunction;->parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/ExponentialFunction;

    move-result-object v1

    .line 76
    .restart local v1    # "func":Lcom/cerience/reader/pdf/Function;
    goto :goto_1

    .end local v1    # "func":Lcom/cerience/reader/pdf/Function;
    :cond_5
    const/4 v4, 0x3

    if-ne v2, v4, :cond_6

    .line 77
    invoke-static {p0, v0}, Lcom/cerience/reader/pdf/StitchingFunction;->parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/StitchingFunction;

    move-result-object v1

    .line 78
    .restart local v1    # "func":Lcom/cerience/reader/pdf/Function;
    goto :goto_1

    .end local v1    # "func":Lcom/cerience/reader/pdf/Function;
    :cond_6
    const/4 v4, 0x4

    if-ne v2, v4, :cond_7

    .line 79
    invoke-static {p0, v0}, Lcom/cerience/reader/pdf/PostScriptFunction;->parse(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PostScriptFunction;

    move-result-object v1

    .line 80
    .restart local v1    # "func":Lcom/cerience/reader/pdf/Function;
    goto :goto_1

    .line 81
    .end local v1    # "func":Lcom/cerience/reader/pdf/Function;
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unimplemented function type ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 158
    const/4 v0, 0x0

    return-object v0
.end method

.method protected clone(Lcom/cerience/reader/pdf/Function;)V
    .locals 1
    .param p1, "newObj"    # Lcom/cerience/reader/pdf/Function;

    .prologue
    .line 165
    iget v0, p0, Lcom/cerience/reader/pdf/Function;->m:I

    iput v0, p1, Lcom/cerience/reader/pdf/Function;->m:I

    .line 166
    iget v0, p0, Lcom/cerience/reader/pdf/Function;->n:I

    iput v0, p1, Lcom/cerience/reader/pdf/Function;->n:I

    .line 167
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    invoke-virtual {v0}, [[D->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    iput-object v0, p1, Lcom/cerience/reader/pdf/Function;->domain:[[D

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    if-eqz v0, :cond_1

    .line 171
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    invoke-virtual {v0}, [[D->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    iput-object v0, p1, Lcom/cerience/reader/pdf/Function;->range:[[D

    .line 173
    :cond_1
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Function;->hasRange:Z

    iput-boolean v0, p1, Lcom/cerience/reader/pdf/Function;->hasRange:Z

    .line 174
    return-void
.end method

.method getDomainMax(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 206
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x1

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getDomainMin(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 202
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getHasRange()Z
    .locals 1

    .prologue
    .line 218
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Function;->hasRange:Z

    return v0
.end method

.method getInputSize()I
    .locals 1

    .prologue
    .line 191
    iget v0, p0, Lcom/cerience/reader/pdf/Function;->m:I

    return v0
.end method

.method getOutputSize()I
    .locals 1

    .prologue
    .line 198
    iget v0, p0, Lcom/cerience/reader/pdf/Function;->n:I

    return v0
.end method

.method getRangeMax(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 214
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x1

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method getRangeMin(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 210
    iget-object v0, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    aget-object v0, v0, p1

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method abstract getType()I
.end method

.method protected init(Lcom/cerience/reader/pdf/PDFDict;)Z
    .locals 12
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v11, 0x2

    const/16 v10, 0x20

    const/4 v6, 0x1

    const/4 v9, -0x1

    const/4 v5, 0x0

    .line 97
    filled-new-array {v10, v11}, [I

    move-result-object v4

    sget-object v7, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[D

    iput-object v4, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    .line 98
    const-string v4, "/Domain"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v4, :cond_0

    .line 99
    const-string v4, "Function is missing domain"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 149
    :goto_0
    return v4

    :cond_0
    move-object v0, v2

    .line 102
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 103
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    iput v4, p0, Lcom/cerience/reader/pdf/Function;->m:I

    .line 104
    iget v4, p0, Lcom/cerience/reader/pdf/Function;->m:I

    if-le v4, v10, :cond_1

    .line 105
    const-string v4, "Functions with more than 32 inputs are unsupported"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 107
    goto :goto_0

    .line 109
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget v4, p0, Lcom/cerience/reader/pdf/Function;->m:I

    if-lt v1, v4, :cond_2

    .line 123
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/Function;->hasRange:Z

    .line 124
    iput v5, p0, Lcom/cerience/reader/pdf/Function;->n:I

    .line 125
    const-string v4, "/Range"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_6

    .line 126
    filled-new-array {v10, v11}, [I

    move-result-object v4

    sget-object v7, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[D

    iput-object v4, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    .line 127
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/Function;->hasRange:Z

    move-object v0, v2

    .line 128
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 129
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    iput v4, p0, Lcom/cerience/reader/pdf/Function;->n:I

    .line 130
    iget v4, p0, Lcom/cerience/reader/pdf/Function;->n:I

    if-le v4, v10, :cond_5

    .line 131
    const-string v4, "Functions with more than 32 outputs are unsupported"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 133
    goto :goto_0

    .line 110
    :cond_2
    mul-int/lit8 v4, v1, 0x2

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_3

    .line 111
    const-string v4, "Illegal value in function domain array"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 112
    goto :goto_0

    .line 114
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    aget-object v4, v4, v1

    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v4, v5

    .line 115
    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_4

    .line 116
    const-string v4, "Illegal value in function domain array"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 117
    goto :goto_0

    .line 119
    :cond_4
    iget-object v4, p0, Lcom/cerience/reader/pdf/Function;->domain:[[D

    aget-object v4, v4, v1

    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v4, v6

    .line 109
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 135
    :cond_5
    const/4 v1, 0x0

    :goto_2
    iget v4, p0, Lcom/cerience/reader/pdf/Function;->n:I

    if-lt v1, v4, :cond_7

    :cond_6
    move v4, v6

    .line 149
    goto/16 :goto_0

    .line 136
    :cond_7
    mul-int/lit8 v4, v1, 0x2

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_8

    .line 137
    const-string v4, "Illegal value in function range array"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 138
    goto/16 :goto_0

    .line 140
    :cond_8
    iget-object v4, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    aget-object v4, v4, v1

    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v4, v5

    .line 141
    mul-int/lit8 v4, v1, 0x2

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_9

    .line 142
    const-string v4, "Illegal value in function range array"

    invoke-static {v9, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v4, v5

    .line 143
    goto/16 :goto_0

    .line 145
    :cond_9
    iget-object v4, p0, Lcom/cerience/reader/pdf/Function;->range:[[D

    aget-object v4, v4, v1

    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v4, v6

    .line 135
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method abstract transform([D[D)V
.end method
