.class Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;
.super Ljava/lang/Object;
.source "RenderOutputDev.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/RenderOutputDev;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RenderOutputState"
.end annotation


# instance fields
.field private clipBox:Lcom/cerience/reader/render/XYRect;

.field private clipPaths:[Landroid/graphics/Path;

.field private fastTextFlags:I

.field private next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

.field public softMaskObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 1766
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1767
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->fastTextFlags:I

    .line 1768
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/render/XYRect;)V
    .locals 0

    .prologue
    .line 1760
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipBox:Lcom/cerience/reader/render/XYRect;

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 1760
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipBox:Lcom/cerience/reader/render/XYRect;

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)[Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 1761
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;[Landroid/graphics/Path;)V
    .locals 0

    .prologue
    .line 1761
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    return-void
.end method

.method static synthetic access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I
    .locals 1

    .prologue
    .line 1763
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->fastTextFlags:I

    return v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V
    .locals 0

    .prologue
    .line 1763
    iput p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->fastTextFlags:I

    return-void
.end method

.method static synthetic access$6(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)V
    .locals 0

    .prologue
    .line 1759
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;
    .locals 1

    .prologue
    .line 1759
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    return-object v0
.end method


# virtual methods
.method addClipPath(Landroid/graphics/Path;S)V
    .locals 5
    .param p1, "clipPathA"    # Landroid/graphics/Path;
    .param p2, "styleA"    # S

    .prologue
    .line 1771
    and-int/lit8 v3, p2, 0x1

    if-eqz v3, :cond_0

    .line 1772
    and-int/lit8 v3, p2, 0x4

    if-eqz v3, :cond_1

    .line 1773
    sget-object v3, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, v3}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 1778
    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    if-nez v3, :cond_2

    .line 1779
    const/4 v3, 0x1

    new-array v3, v3, [Landroid/graphics/Path;

    iput-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    .line 1780
    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    .line 1793
    :goto_1
    return-void

    .line 1775
    :cond_1
    sget-object v3, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, v3}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    goto :goto_0

    .line 1784
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    .line 1785
    .local v1, "oldClipPaths":[Landroid/graphics/Path;
    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    array-length v3, v3

    add-int/lit8 v0, v3, 0x1

    .line 1786
    .local v0, "numPaths":I
    new-array v3, v0, [Landroid/graphics/Path;

    iput-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    .line 1787
    const/4 v2, 0x0

    .local v2, "pathCount":I
    :goto_2
    add-int/lit8 v3, v0, -0x1

    if-lt v2, v3, :cond_3

    .line 1790
    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    add-int/lit8 v4, v0, -0x1

    aput-object p1, v3, v4

    goto :goto_1

    .line 1788
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    aget-object v4, v1, v2

    aput-object v4, v3, v2

    .line 1787
    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method getClipPathPaths()[Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 1796
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->clipPaths:[Landroid/graphics/Path;

    return-object v0
.end method
