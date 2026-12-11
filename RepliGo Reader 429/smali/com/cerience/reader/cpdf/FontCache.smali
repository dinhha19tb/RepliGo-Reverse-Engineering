.class Lcom/cerience/reader/cpdf/FontCache;
.super Ljava/lang/Object;
.source "FontCache.java"


# instance fields
.field protected cache:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/cpdf/BaseFont;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/FontCache;->cache:Ljava/util/ArrayList;

    .line 18
    return-void
.end method


# virtual methods
.method add(Lcom/cerience/reader/cpdf/BaseFont;)V
    .locals 1
    .param p1, "font"    # Lcom/cerience/reader/cpdf/BaseFont;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontCache;->cache:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    return-void
.end method

.method clear()V
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontCache;->cache:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 45
    return-void
.end method

.method find(Lcom/cerience/reader/render/FontObj;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 4
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;

    .prologue
    .line 32
    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontCache;->cache:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 36
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 32
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 33
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    iget-object v2, v0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->hashCode:I

    iget v3, p1, Lcom/cerience/reader/render/FontObj;->hashCode:I

    if-ne v2, v3, :cond_0

    goto :goto_0
.end method

.method find(Ljava/lang/String;FILjava/lang/String;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "encoding"    # Ljava/lang/String;

    .prologue
    .line 21
    iget-object v2, p0, Lcom/cerience/reader/cpdf/FontCache;->cache:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 28
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return-object v0

    .line 21
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 22
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v1

    .line 23
    .local v1, "fontObj":Lcom/cerience/reader/render/FontObj;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getSize()F

    move-result v3

    cmpl-float v3, v3, p2

    if-nez v3, :cond_0

    iget v3, v1, Lcom/cerience/reader/render/FontObj;->color:I

    if-ne v3, p3, :cond_0

    .line 24
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getBaseFontName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 25
    :cond_3
    iget-object v3, v1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0
.end method
