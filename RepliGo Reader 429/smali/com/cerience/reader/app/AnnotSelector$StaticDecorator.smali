.class Lcom/cerience/reader/app/AnnotSelector$StaticDecorator;
.super Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StaticDecorator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 677
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$StaticDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    .line 678
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 679
    return-void
.end method


# virtual methods
.method protected draw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 690
    return-void
.end method

.method protected drawHandles(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 693
    return-void
.end method

.method protected hitTest(II)Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 683
    const/4 v0, 0x0

    return-object v0
.end method

.method protected updateRect(Landroid/graphics/Point;)V
    .locals 0
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    .line 687
    return-void
.end method
