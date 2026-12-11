.class abstract Lcom/cerience/reader/pdf/GfxPattern;
.super Ljava/lang/Object;
.source "GfxPattern.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private type:I


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0
    .param p1, "typeA"    # I

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/cerience/reader/pdf/GfxPattern;->type:I

    .line 28
    return-void
.end method

.method static parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxPattern;
    .locals 4
    .param p0, "obj"    # Ljava/lang/Object;

    .prologue
    .line 34
    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_1

    move-object v2, p0

    .line 35
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v3, "/PatternType"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 41
    .local v0, "obj1":Ljava/lang/Object;
    :goto_0
    const/4 v1, 0x0

    .line 42
    .local v1, "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    move-object v2, v0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    .line 43
    invoke-static {p0}, Lcom/cerience/reader/pdf/GfxTilingPattern;->parse2(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxTilingPattern;

    move-result-object v1

    .line 47
    .end local v0    # "obj1":Ljava/lang/Object;
    .end local v1    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    :cond_0
    :goto_1
    return-object v1

    .line 36
    :cond_1
    instance-of v2, p0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_2

    move-object v2, p0

    .line 37
    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v2

    const-string v3, "/PatternType"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 38
    .restart local v0    # "obj1":Ljava/lang/Object;
    goto :goto_0

    .line 39
    .end local v0    # "obj1":Ljava/lang/Object;
    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    .line 44
    .restart local v0    # "obj1":Ljava/lang/Object;
    .restart local v1    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    :cond_3
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_0

    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "obj1":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 45
    invoke-static {p0}, Lcom/cerience/reader/pdf/GfxShadingPattern;->parse2(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxShadingPattern;

    move-result-object v1

    goto :goto_1
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 53
    const/4 v0, 0x0

    return-object v0
.end method

.method protected clone(Lcom/cerience/reader/pdf/GfxPattern;)V
    .locals 1
    .param p1, "newObj"    # Lcom/cerience/reader/pdf/GfxPattern;

    .prologue
    .line 65
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPattern;->type:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxPattern;->type:I

    .line 66
    return-void
.end method

.method getType()I
    .locals 1

    .prologue
    .line 69
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPattern;->type:I

    return v0
.end method
