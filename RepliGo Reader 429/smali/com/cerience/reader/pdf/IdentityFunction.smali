.class Lcom/cerience/reader/pdf/IdentityFunction;
.super Lcom/cerience/reader/pdf/Function;
.source "IdentityFunction.java"


# direct methods
.method constructor <init>()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/16 v5, 0x20

    .line 24
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Function;-><init>()V

    .line 29
    iput v5, p0, Lcom/cerience/reader/pdf/IdentityFunction;->m:I

    .line 30
    iput v5, p0, Lcom/cerience/reader/pdf/IdentityFunction;->n:I

    .line 31
    const/4 v1, 0x2

    filled-new-array {v5, v1}, [I

    move-result-object v1

    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[D

    iput-object v1, p0, Lcom/cerience/reader/pdf/IdentityFunction;->domain:[[D

    .line 32
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v5, :cond_0

    .line 36
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/IdentityFunction;->hasRange:Z

    .line 37
    return-void

    .line 33
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/IdentityFunction;->domain:[[D

    aget-object v1, v1, v0

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v6

    .line 34
    iget-object v1, p0, Lcom/cerience/reader/pdf/IdentityFunction;->domain:[[D

    aget-object v1, v1, v0

    const/4 v2, 0x1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    aput-wide v3, v1, v2

    .line 32
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 58
    new-instance v0, Lcom/cerience/reader/pdf/IdentityFunction;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/IdentityFunction;-><init>()V

    .line 59
    .local v0, "newObj":Lcom/cerience/reader/pdf/IdentityFunction;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/Function;->clone(Lcom/cerience/reader/pdf/Function;)V

    .line 61
    return-object v0
.end method

.method getType()I
    .locals 1

    .prologue
    .line 40
    const/4 v0, -0x1

    return v0
.end method

.method transform([D[D)V
    .locals 3
    .param p1, "in"    # [D
    .param p2, "out"    # [D

    .prologue
    .line 49
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x20

    if-lt v0, v1, :cond_0

    .line 52
    return-void

    .line 50
    :cond_0
    aget-wide v1, p1, v0

    aput-wide v1, p2, v0

    .line 49
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
