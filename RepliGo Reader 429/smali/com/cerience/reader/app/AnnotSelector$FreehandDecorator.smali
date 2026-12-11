.class Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;
.super Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FreehandDecorator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 758
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    .line 759
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 760
    return-void
.end method


# virtual methods
.method protected clipToPage(Lcom/cerience/reader/render/XYRect;)V
    .locals 3
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/4 v2, 0x0

    .line 765
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    if-le v0, v1, :cond_0

    .line 766
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 768
    :cond_0
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    if-le v0, v1, :cond_1

    .line 769
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 771
    :cond_1
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    if-gez v0, :cond_2

    .line 772
    iput v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 774
    :cond_2
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    if-gez v0, :cond_3

    .line 775
    iput v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 777
    :cond_3
    return-void
.end method
