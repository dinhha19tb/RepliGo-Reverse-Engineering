.class Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;
.super Ljava/lang/Object;
.source "GfxCIDFont.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/GfxCIDFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CmpWidthExcep"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;)V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxCIDFont$CmpWidthExcep;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4
    .param p1, "o1"    # Ljava/lang/Object;
    .param p2, "o2"    # Ljava/lang/Object;

    .prologue
    .line 45
    move-object v0, p1

    check-cast v0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    .local v0, "w1":Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
    move-object v1, p2

    .line 46
    check-cast v1, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;

    .line 47
    .local v1, "w2":Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;
    iget v2, v0, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    iget v3, v1, Lcom/cerience/reader/pdf/GfxCIDFont$WidthExcep;->first:I

    sub-int/2addr v2, v3

    return v2
.end method
