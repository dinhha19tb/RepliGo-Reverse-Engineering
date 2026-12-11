.class public Lcom/cerience/reader/cpdf/PdfUtils$Separator;
.super Ljava/lang/Object;
.source "PdfUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Separator"
.end annotation


# instance fields
.field first:Z

.field private final s:Ljava/lang/String;


# direct methods
.method public constructor <init>(C)V
    .locals 1
    .param p1, "c"    # C

    .prologue
    .line 399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 397
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->first:Z

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->s:Ljava/lang/String;

    .line 401
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 403
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 397
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->first:Z

    .line 404
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->s:Ljava/lang/String;

    .line 405
    return-void
.end method

.method public static isEmpty(Ljava/lang/Iterable;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable",
            "<TT;>;)Z"
        }
    .end annotation

    .prologue
    .line 415
    .local p0, "items":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static wrap(Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "wrap"    # Ljava/lang/String;
    .param p2, "between"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable",
            "<TT;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 419
    .local p1, "items":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-static {p0, p0, p1, p2}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->wrap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static wrap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "begin"    # Ljava/lang/String;
    .param p1, "end"    # Ljava/lang/String;
    .param p3, "between"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable",
            "<TT;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 423
    .local p2, "items":Ljava/lang/Iterable;, "Ljava/lang/Iterable<TT;>;"
    invoke-static {p2}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->isEmpty(Ljava/lang/Iterable;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 424
    const-string v3, ""

    .line 429
    :goto_0
    return-object v3

    .line 425
    :cond_0
    move-object v0, p0

    .line 426
    .local v0, "$":Ljava/lang/String;
    new-instance v1, Lcom/cerience/reader/cpdf/PdfUtils$Separator;

    invoke-direct {v1, p3}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;-><init>(Ljava/lang/String;)V

    .line 427
    .local v1, "s":Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 429
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 427
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Object;

    .line 428
    .local v2, "t":Ljava/lang/Object;, "TT;"
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public static wrap(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "begin"    # Ljava/lang/String;
    .param p1, "end"    # Ljava/lang/String;
    .param p2, "items"    # [Ljava/lang/Object;
    .param p3, "between"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[TT;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 434
    array-length v3, p2

    if-nez v3, :cond_0

    .line 435
    const-string v3, ""

    .line 440
    :goto_0
    return-object v3

    .line 436
    :cond_0
    move-object v0, p0

    .line 437
    .local v0, "$":Ljava/lang/String;
    new-instance v1, Lcom/cerience/reader/cpdf/PdfUtils$Separator;

    invoke-direct {v1, p3}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;-><init>(Ljava/lang/String;)V

    .line 438
    .local v1, "s":Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    array-length v4, p2

    const/4 v3, 0x0

    :goto_1
    if-lt v3, v4, :cond_1

    .line 440
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 438
    :cond_1
    aget-object v2, p2, v3

    .line 439
    .local v2, "t":Ljava/lang/Object;, "TT;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 438
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 408
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->first:Z

    if-nez v0, :cond_0

    .line 409
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->s:Ljava/lang/String;

    .line 411
    :goto_0
    return-object v0

    .line 410
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->first:Z

    .line 411
    const-string v0, ""

    goto :goto_0
.end method
